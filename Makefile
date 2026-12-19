.PHONY: serve check

## Serve the Jekyll blog locally with baseurl override:
serve:
	cd docs && bundle exec jekyll serve --config _config.yml,_config_dev.yml --livereload

## Run the CI quality checks locally (Markdown, front matter, strict build, internal links):
check:
	npx -y markdownlint-cli2
	ruby scripts/check_front_matter.rb docs
	cd docs && JEKYLL_ENV=production bundle exec jekyll build --strict_front_matter
	cd docs && bundle exec htmlproofer _site --disable-external --ignore-empty-mailto
