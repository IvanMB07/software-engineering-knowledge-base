<#
.SYNOPSIS
    Token Bucket Rate Limiter for NVIDIA API quota management
.DESCRIPTION
    Implements a token bucket algorithm with persistence to manage NVIDIA API requests.
    Handles 429 errors with exponential backoff and automatic concurrency reduction.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
    State file: .sekb-work/state/rate-limit.json
#>

param(
    [string]$StatePath = ".\.sekb-work\state\rate-limit.json",
    [int]$Capacity = 40,
    [double]$RefillRate = 0.6667,  # tokens per second (40/min)
    [double]$ReserveRatio = 0.20,   # 20% reserved for orchestrator
    [int]$MaxRetries = 3,
    [int]$BackoffBase = 1,          # seconds
    [int]$BackoffMax = 30,          # seconds
    [switch]$ConsumeToken,
    [int]$TokensToConsume = 1,
    [switch]$ReportStats
)

# Ensure state directory exists
$stateDir = Split-Path $StatePath -Parent
if (-not (Test-Path $stateDir)) {
    New-Item -ItemType Directory -Path $stateDir -Force | Out-Null
}

# Load or initialize state
function Get-RateLimitState {
    if (Test-Path $StatePath) {
        $json = Get-Content $StatePath -Raw -ErrorAction SilentlyContinue
        if ($json) {
            return $json | ConvertFrom-Json
        }
    }
    # Default state
    return [pscustomobject]@{
        bucket = [pscustomobject]@{
            capacity = $Capacity
            tokens = $Capacity
            refill_rate = $RefillRate
            last_refill = (Get-Date).ToString("o")
        }
        concurrency = [pscustomobject]@{
            current = 3
            max = 3
            reserved_for_orchestrator = 1
        }
        stats = [pscustomobject]@{
            total_requests = 0
            total_429_errors = 0
            total_retries = 0
            current_backoff = 0
        }
    }
}

function Save-RateLimitState {
    param($State)
    $State | ConvertTo-Json -Depth 5 | Set-Content $StatePath -Encoding UTF8
}

function Refill-Tokens {
    param($Bucket)
    $now = Get-Date
    $last = [DateTime]::Parse($Bucket.last_refill)
    $elapsed = ($now - $last).TotalSeconds
    $newTokens = [math]::Min($Bucket.capacity, $Bucket.tokens + ($elapsed * $Bucket.refill_rate))
    $Bucket.tokens = $newTokens
    $Bucket.last_refill = $now.ToString("o")
    return $Bucket
}

function Get-AvailableTokens {
    param($State)
    $State.bucket = Refill-Tokens $State.bucket
    $reserved = [math]::Floor($State.bucket.capacity * $ReserveRatio)
    $available = [math]::Max(0, [math]::Floor($State.bucket.tokens) - $reserved)
    return $available
}

function Consume-Tokens {
    param($State, $Count)
    $State.bucket = Refill-Tokens $State.bucket
    $available = Get-AvailableTokens $State
    if ($available -ge $Count) {
        $State.bucket.tokens -= $Count
        $State.stats.total_requests += $Count
        Save-RateLimitState $State
        return $true
    }
    return $false
}

function Wait-ForTokens {
    param($State, $Count, $Timeout = 60)
    $start = Get-Date
    while ($true) {
        if (Consume-Tokens $State $Count) {
            return $true
        }
        $elapsed = (Get-Date - $start).TotalSeconds
        if ($elapsed -gt $Timeout) {
            Write-Warning "Rate limit timeout after ${Timeout}s"
            return $false
        }
        # Wait a bit before retry
        Start-Sleep -Milliseconds 500
    }
}

function Handle-429Error {
    param($State)
    $State.stats.total_429_errors++
    $State.stats.total_retries++
    
    # Exponential backoff
    $backoff = [math]::Min($BackoffBase * [math]::Pow(2, $State.stats.total_retries - 1), $BackoffMax)
    $State.stats.current_backoff = $backoff
    
    Write-Warning "HTTP 429 received. Backoff: ${backoff}s (retry #$($State.stats.total_retries))"
    Start-Sleep -Seconds $backoff
    
    # Reduce concurrency on repeated 429s
    if ($State.stats.total_429_errors -ge 3 -and $State.concurrency.current -gt 1) {
        $State.concurrency.current--
        Write-Warning "Reducing concurrency to $($State.concurrency.current)"
    }
    
    Save-RateLimitState $State
    return $State
}

function Reset-Backoff {
    param($State)
    $State.stats.current_backoff = 0
    Save-RateLimitState $State
}

# Main execution
$state = Get-RateLimitState

if ($ReportStats) {
    $available = Get-AvailableTokens $state
    Write-Host "=== Rate Limit Status ==="
    Write-Host "Capacity: $($state.bucket.capacity) RPM"
    Write-Host "Current tokens: $([math]::Floor($state.bucket.tokens))"
    Write-Host "Available (minus reserve): $available"
    Write-Host "Concurrency: $($state.concurrency.current)/$($state.concurrency.max)"
    Write-Host "Total requests: $($state.stats.total_requests)"
    Write-Host "429 errors: $($state.stats.total_429_errors)"
    Write-Host "Retries: $($state.stats.total_retries)"
    Write-Host "Current backoff: $($state.stats.current_backoff)s"
    exit 0
}

if ($ConsumeToken) {
    $success = Consume-Tokens $state $TokensToConsume
    if ($success) {
        Write-Host "OK"
        exit 0
    } else {
        Write-Host "RATE_LIMITED"
        exit 1
    }
}

# Default: show status
$available = Get-AvailableTokens $state
Write-Host "Tokens available: $available / $($state.bucket.capacity) (reserved: $([math]::Floor($state.bucket.capacity * $ReserveRatio)))"
Write-Host "Concurrency: $($state.concurrency.current)"
Save-RateLimitState $state