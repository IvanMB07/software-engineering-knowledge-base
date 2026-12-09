<#
.SYNOPSIS
    Token Bucket Rate Limiter for NVIDIA API quota management - Module
.DESCRIPTION
    Implements a token bucket algorithm with persistence to manage NVIDIA API requests.
    Handles 429 errors with exponential backoff and automatic concurrency reduction.
    This is a MODULE - only exports functions, no execution on import.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
#>

$script:DefaultStatePath = ".\.sekb-work\state\rate-limit.json"
$script:DefaultCapacity = 40
$script:DefaultRefillRate = 0.6667
$script:DefaultReserveRatio = 0.20
$script:DefaultBackoffBase = 1
$script:DefaultBackoffMax = 30

function Get-RateLimitState {
    param(
        [string]$StatePath = $script:DefaultStatePath,
        [int]$Capacity = $script:DefaultCapacity,
        [double]$RefillRate = $script:DefaultRefillRate
    )
    if (Test-Path $StatePath) {
        $json = Get-Content $StatePath -Raw -ErrorAction SilentlyContinue
        if ($json) {
            return $json | ConvertFrom-Json
        }
    }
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
    param($State, [string]$StatePath = $script:DefaultStatePath)
    $stateDir = Split-Path $StatePath -Parent
    if (-not (Test-Path $stateDir)) {
        New-Item -ItemType Directory -Path $stateDir -Force | Out-Null
    }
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
    param($State, [double]$ReserveRatio = $script:DefaultReserveRatio)
    $State.bucket = Refill-Tokens $State.bucket
    $reserved = [math]::Floor($State.bucket.capacity * $ReserveRatio)
    $available = [math]::Max(0, [math]::Floor($State.bucket.tokens) - $reserved)
    return $available
}

function Consume-Tokens {
    param($State, [int]$Count = 1, [double]$ReserveRatio = $script:DefaultReserveRatio)
    $State.bucket = Refill-Tokens $State.bucket
    $available = Get-AvailableTokens $State $ReserveRatio
    if ($available -ge $Count) {
        $State.bucket.tokens -= $Count
        $State.stats.total_requests += $Count
        return $true
    }
    return $false
}

function Wait-ForTokens {
    param($State, [int]$Count = 1, [int]$Timeout = 60, [double]$ReserveRatio = $script:DefaultReserveRatio)
    $start = Get-Date
    while ($true) {
        if (Consume-Tokens $State $Count $ReserveRatio) {
            return $true
        }
        $elapsed = (Get-Date - $start).TotalSeconds
        if ($elapsed -gt $Timeout) {
            Write-Warning "Rate limit timeout after ${Timeout}s"
            return $false
        }
        Start-Sleep -Milliseconds 500
    }
}

function Handle-429Error {
    param($State, [int]$BackoffBase = $script:DefaultBackoffBase, [int]$BackoffMax = $script:DefaultBackoffMax)
    $State.stats.total_429_errors++
    $State.stats.total_retries++
    
    $backoff = [math]::Min($BackoffBase * [math]::Pow(2, $State.stats.total_retries - 1), $BackoffMax)
    $State.stats.current_backoff = $backoff
    
    Write-Warning "HTTP 429 received. Backoff: ${backoff}s (retry #$($State.stats.total_retries))"
    Start-Sleep -Seconds $backoff
    
    if ($State.stats.total_429_errors -ge 3 -and $State.concurrency.current -gt 1) {
        $State.concurrency.current--
        Write-Warning "Reducing concurrency to $($State.concurrency.current)"
    }
    
    return $State
}

function Reset-Backoff {
    param($State)
    $State.stats.current_backoff = 0
    return $State
}

function Get-RateLimitStatus {
    param($State, [double]$ReserveRatio = $script:DefaultReserveRatio)
    $available = Get-AvailableTokens $State $ReserveRatio
    return [pscustomobject]@{
        Capacity = $State.bucket.capacity
        CurrentTokens = [math]::Floor($State.bucket.tokens)
        Available = $available
        Reserved = [math]::Floor($State.bucket.capacity * $ReserveRatio)
        Concurrency = $State.concurrency.current
        MaxConcurrency = $State.concurrency.max
        TotalRequests = $State.stats.total_requests
        Total429Errors = $State.stats.total_429_errors
        TotalRetries = $State.stats.total_retries
        CurrentBackoff = $State.stats.current_backoff
    }
}

Export-ModuleMember -Function @(
    'Get-RateLimitState',
    'Save-RateLimitState',
    'Get-AvailableTokens',
    'Consume-Tokens',
    'Wait-ForTokens',
    'Handle-429Error',
    'Reset-Backoff',
    'Get-RateLimitStatus'
)