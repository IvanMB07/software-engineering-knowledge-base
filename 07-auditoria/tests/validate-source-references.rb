#!/usr/bin/env ruby
# frozen_string_literal: true

require "date"
require "yaml"

ROOT = File.expand_path("../..", __dir__)
SOURCE_ROOT = File.join(ROOT, "03-fuentes")
VERSIONABLE_TYPES = %w[technology tool standard configuration procedure pattern architecture case-study decision].freeze

def frontmatter(path)
  text = File.read(path, encoding: "UTF-8")
  match = text.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
  return [nil, text] unless match

  [YAML.safe_load(match[1], permitted_classes: [Date, Time], aliases: true) || {}, text]
end

def normalize(value)
  value.to_s
       .unicode_normalize(:nfkd)
       .gsub(/\p{Mn}/, "")
       .downcase
       .gsub(/[^a-z0-9]+/, "-")
       .gsub(/-y-/, "-")
       .gsub(/\A-|-+\z/, "")
end

source_files = Dir.glob(File.join(SOURCE_ROOT, "**", "*.md")).sort
source_index = Hash.new { |hash, key| hash[key] = [] }

source_files.each do |path|
  metadata, text = frontmatter(path)
  next unless metadata.is_a?(Hash) && metadata["tipo"] == "source"

  values = [File.basename(path, ".md"), metadata["titulo"]]
  aliases = metadata["aliases"]
  values.concat(aliases.is_a?(Array) ? aliases : [])
  h1 = text.match(/^#\s+(.+?)\s*$/)
  values << h1[1] if h1

  values.compact.each do |value|
    key = normalize(value)
    source_index[key] << path unless source_index[key].include?(path)
  end
end

errors = []
checked_notes = 0
checked_references = 0

Dir.glob(File.join(ROOT, "02-conocimiento", "**", "*.md")).sort.each do |path|
  relative = path.delete_prefix("#{ROOT}/").tr("\\\\", "/")
  unless File.file?(path)
    errors << "#{relative}: knowledge note is missing"
    next
  end

  metadata, = frontmatter(path)
  unless metadata.is_a?(Hash)
    errors << "#{relative}: frontmatter is missing or invalid"
    next
  end

  type = metadata["tipo"].to_s
  sources = metadata["fuentes"]
  checked_notes += 1

  if VERSIONABLE_TYPES.include?(type) && (!sources.is_a?(Array) || sources.empty?)
    errors << "#{relative}: type '#{type}' requires a non-empty fuentes list"
    next
  end

  next if sources.nil?
  unless sources.is_a?(Array)
    errors << "#{relative}: fuentes must be a YAML list"
    next
  end

  sources.each do |entry|
    checked_references += 1
    unless entry.is_a?(String) && (match = entry.match(/\A\[\[([^\]]+)\]\]\z/))
      errors << "#{relative}: fuentes entry must be a quoted wikilink to a source note: #{entry.inspect}"
      next
    end

    target = match[1].split("|", 2).first.split("#", 2).first.strip
    candidate = target.end_with?(".md") ? target : "#{target}.md"
    exact = File.expand_path(candidate, ROOT)
    resolved = if exact.start_with?("#{SOURCE_ROOT}/") && File.file?(exact)
                 [exact]
               else
                 source_index[normalize(target)]
               end

    if resolved.nil? || resolved.empty?
      errors << "#{relative}: source reference does not resolve to a note in 03-fuentes: [[#{target}]]"
    elsif resolved.length > 1
      names = resolved.map { |item| item.delete_prefix("#{ROOT}/") }.join(", ")
      errors << "#{relative}: ambiguous source reference [[#{target}]] resolves to #{names}"
    end
  end
end

if errors.any?
  errors.each { |error| warn "SOURCE_REFERENCE_ERROR\t#{error}" }
  warn "Source reference validation failed: #{errors.length} error(s), #{checked_notes} knowledge note(s), #{checked_references} reference(s)."
  exit 1
end

puts "PASS: source references (#{checked_notes} knowledge notes, #{checked_references} wikilink references)"
