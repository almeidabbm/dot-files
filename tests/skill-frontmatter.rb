require 'yaml'

Dir.glob(File.expand_path('../.ai/skills/*/SKILL.md', __dir__)).sort.each do |path|
  frontmatter = File.read(path).match(/\A---\n(.*?)\n---\n/m)
  abort "#{path}: missing YAML frontmatter" unless frontmatter
  begin
    metadata = YAML.safe_load(frontmatter[1])
  rescue Psych::SyntaxError => error
    abort "#{path}: #{error.message}"
  end
  name = File.basename(File.dirname(path))
  abort "#{path}: expected skill name #{name}" unless metadata.is_a?(Hash) && metadata['name'] == name
  description = metadata['description']
  abort "#{path}: expected a description" unless description.is_a?(String) && !description.strip.empty?
end
