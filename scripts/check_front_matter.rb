# Lint the front matter of blog posts in docs/_posts.
#
# Errors (exit 1): missing required keys, date not matching the file name,
# last_modified_at before date, image file not found, unknown layout.
# Warnings (exit 0): title or description longer than what search engines show.
#
# Usage: ruby scripts/check_front_matter.rb [docs_dir]

require "yaml"
require "date"

DOCS = File.expand_path(ARGV[0] || File.join(__dir__, "..", "docs"))
REQUIRED = %w[layout title description date image categories].freeze
MAX_TITLE = 70
MAX_DESCRIPTION = 160

errors = []
warnings = []

posts = Dir[File.join(DOCS, "_posts", "*.md")].sort
abort "No posts found in #{DOCS}/_posts" if posts.empty?

posts.each do |path|
  name = File.basename(path)
  raw = File.read(path)[/\A---\s*\n(.*?)\n---\s*\n/m, 1]
  if raw.nil?
    errors << "#{name}: no front matter"
    next
  end

  begin
    fm = YAML.safe_load(raw, permitted_classes: [Date, Time])
  rescue Psych::Exception => e
    errors << "#{name}: invalid YAML front matter (#{e.message})"
    next
  end

  (REQUIRED - fm.keys).each { |key| errors << "#{name}: missing '#{key}'" }
  REQUIRED.each do |key|
    next unless fm.key?(key)
    value = fm[key]
    errors << "#{name}: empty '#{key}'" if value.nil? || (value.respond_to?(:empty?) && value.empty?)
  end

  errors << "#{name}: layout is '#{fm["layout"]}', expected 'post'" if fm["layout"] && fm["layout"] != "post"

  file_date = name[/\A(\d{4}-\d{2}-\d{2})-/, 1]
  if file_date.nil?
    errors << "#{name}: file name must start with YYYY-MM-DD-"
  elsif fm["date"] && fm["date"].to_date.to_s != file_date
    errors << "#{name}: date #{fm["date"].to_date} differs from file name date #{file_date}"
  end

  if fm["date"] && fm["last_modified_at"] && fm["last_modified_at"].to_date < fm["date"].to_date
    errors << "#{name}: last_modified_at #{fm["last_modified_at"].to_date} is before date #{fm["date"].to_date}"
  end

  image = fm["image"].to_s
  if image.start_with?("/") && !File.file?(File.join(DOCS, image))
    errors << "#{name}: image #{image} not found in docs/"
  end

  title = fm["title"].to_s
  description = fm["description"].to_s
  warnings << "#{name}: title is #{title.length} characters (search engines show ~#{MAX_TITLE})" if title.length > MAX_TITLE
  warnings << "#{name}: description is #{description.length} characters (search engines show ~#{MAX_DESCRIPTION})" if description.length > MAX_DESCRIPTION
end

warnings.each { |w| puts "warning: #{w}" }
errors.each { |e| puts "error: #{e}" }
puts "Checked #{posts.length} posts: #{errors.length} errors, #{warnings.length} warnings"
exit(errors.empty? ? 0 : 1)
