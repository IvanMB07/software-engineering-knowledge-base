#!/usr/bin/env ruby
# frozen_string_literal: true

require "date"
require "yaml"

ROOT = File.expand_path("../..", __dir__)
SOURCE_ROOT = File.join(ROOT, "03-fuentes")
VERSIONABLE_TYPES = %w[technology tool standard configuration procedure pattern architecture case-study decision].freeze
BLOCK_5_11_PATHS = [
  "02-conocimiento/conceptos/Modelado de datos.md",
  "02-conocimiento/tecnologias/Bases de datos relacionales y no relacionales.md",
  "02-conocimiento/conceptos/Transacciones y consistencia.md",
  "02-conocimiento/practicas/Índices y consultas.md",
  "02-conocimiento/procedimientos/Migraciones de esquema.md",
  "02-conocimiento/patrones/Caché.md",
  "02-conocimiento/arquitecturas/Replicación y particionamiento.md",
  "02-conocimiento/practicas/Integridad, retención y ciclo de vida de datos.md",
  "02-conocimiento/conceptos/Verificación y validación.md",
  "02-conocimiento/conceptos/Calidad del software.md",
  "02-conocimiento/conceptos/Niveles y tipos de pruebas.md",
  "02-conocimiento/practicas/Pruebas unitarias, integración y extremo a extremo.md",
  "02-conocimiento/patrones/Dobles de prueba.md",
  "02-conocimiento/principios/Diseño para la comprobabilidad.md",
  "02-conocimiento/practicas/Cobertura y límites de las métricas.md",
  "02-conocimiento/practicas/Pruebas de rendimiento y seguridad.md",
  "02-conocimiento/practicas/Revisión de código.md",
  "02-conocimiento/procedimientos/Integración continua y calidad automatizada.md",
  "02-conocimiento/practicas/Modelado de amenazas.md",
  "02-conocimiento/principios/Principios de seguridad.md",
  "02-conocimiento/tecnologias/Autenticación y autorización.md",
  "02-conocimiento/configuracion/Gestión de secretos.md",
  "02-conocimiento/practicas/Validación de entradas.md",
  "02-conocimiento/practicas/Seguridad de dependencias y cadena de suministro.md",
  "02-conocimiento/conceptos/Privacidad y minimización de datos.md",
  "02-conocimiento/procedimientos/Registro seguro y respuesta a incidentes.md",
  "02-conocimiento/practicas/Control de versiones y colaboración.md",
  "02-conocimiento/practicas/Estrategias de branching y revisión.md",
  "02-conocimiento/procedimientos/Build, integración y despliegue continuos.md",
  "02-conocimiento/configuracion/Entornos y configuración.md",
  "02-conocimiento/tecnologias/Contenedores e infraestructura como código.md",
  "02-conocimiento/practicas/Observabilidad logs, métricas y trazas.md",
  "02-conocimiento/arquitecturas/Fiabilidad, disponibilidad y recuperación.md",
  "02-conocimiento/procedimientos/Gestión de cambios y releases.md",
  "02-conocimiento/practicas/Incidentes y aprendizaje operativo.md",
  "02-conocimiento/metodologias/Ciclo de desarrollo y modelos de proceso.md",
  "02-conocimiento/metodologias/Ágil Scrum Kanban y cuándo aplican.md",
  "02-conocimiento/practicas/Estimación planificación y priorización.md",
  "02-conocimiento/practicas/Trabajo en equipo y colaboración.md",
  "02-conocimiento/practicas/Gestión de riesgos.md",
  "02-conocimiento/practicas/Documentación técnica.md",
  "02-conocimiento/procedimientos/Revisiones y retrospectivas.md",
  "02-conocimiento/practicas/Métricas de flujo y resultados.md",
  "02-conocimiento/tecnologias/Lenguajes y paradigmas.md",
  "02-conocimiento/tecnologias/Frameworks y bibliotecas.md",
  "02-conocimiento/herramientas/Herramientas de desarrollo.md",
  "02-conocimiento/tecnologias/Plataformas cloud.md",
  "02-conocimiento/herramientas/Sistemas de build y CI-CD.md",
  "02-conocimiento/herramientas/Herramientas de testing, observabilidad y seguridad.md",
  "02-conocimiento/practicas/Descubrimiento y análisis de requisitos.md",
  "02-conocimiento/practicas/Diseño, modelado y arquitectura asistidos por IA.md",
  "02-conocimiento/practicas/Desarrollo, comprensión y refactorización de código.md",
  "02-conocimiento/practicas/Testing, verificación y aseguramiento de calidad.md",
  "02-conocimiento/practicas/Seguridad y análisis de vulnerabilidades.md",
  "02-conocimiento/practicas/Datos, documentación y gestión del conocimiento técnico.md",
  "02-conocimiento/practicas/DevOps, observabilidad y operaciones.md",
  "02-conocimiento/practicas/Gestión de proyectos, planificación y colaboración.md",
  "02-conocimiento/practicas/Mantenimiento, modernización y evolución del software.md"
].freeze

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

BLOCK_5_11_PATHS.each do |relative|
  path = File.join(ROOT, relative)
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

puts "PASS: source references (#{checked_notes} Block 5-11 notes, #{checked_references} wikilink references)"
