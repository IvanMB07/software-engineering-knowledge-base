#!/usr/bin/env ruby
# frozen_string_literal: true

require "date"
require "yaml"

ROOT = File.expand_path("../..", __dir__)
EXCLUDED = %r{(?:^|/)(?:\.git|\.sekb-work|node_modules)(?:/|$)|^04-plantillas/}

errors = []
checked = 0

def collect_duplicate_mapping_keys(node, relative, errors)
  case node
  when Psych::Nodes::Mapping
    seen = {}
    node.children.each_slice(2) do |key_node, value_node|
      key = key_node.respond_to?(:value) ? key_node.value : nil
      if key && seen.key?(key)
        errors << "#{relative}: duplicate YAML key '#{key}'"
      elsif key
        seen[key] = true
      end
      collect_duplicate_mapping_keys(value_node, relative, errors)
    end
  when Psych::Nodes::Sequence
    node.children.each { |child| collect_duplicate_mapping_keys(child, relative, errors) }
  when Psych::Nodes::Document, Psych::Nodes::Stream
    node.children.each { |child| collect_duplicate_mapping_keys(child, relative, errors) }
  end
end


Dir.glob(File.join(ROOT, "**", "*.md")).sort.each do |path|
  relative = path.delete_prefix("#{ROOT}/").tr("\\", "/")
  next if relative.match?(EXCLUDED)

  text = File.read(path, encoding: "UTF-8")
  next unless text.start_with?("---\n", "---\r\n")

  match = text.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
  unless match
    errors << "#{relative}: frontmatter opening delimiter has no closing delimiter"
    next
  end

  begin
    YAML.safe_load(match[1], permitted_classes: [Date, Time], aliases: true)
    collect_duplicate_mapping_keys(Psych.parse(match[1]), relative, errors)
    checked += 1
  rescue Psych::Exception => e
    errors << "#{relative}: #{e.message.lines.first.strip}"
  end
end

if errors.any?
  errors.each { |error| warn "YAML_ERROR\t#{error}" }
  warn "Frontmatter YAML validation failed: #{errors.length} error(s), #{checked} valid file(s)."
  exit 1
end

puts "PASS: YAML frontmatter syntax (#{checked} Markdown files)"
