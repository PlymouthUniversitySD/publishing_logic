# -*- encoding: utf-8 -*-

Gem::Specification.new do |gem|
  gem.authors       = ["Unboxed Consulting"]
  gem.email         = ["enquiries@unboxedconsulting.com"]
  gem.description   = %Q{Publishing logic for ActiveRecord models}
  gem.summary       = %Q{Publishing logic for ActiveRecord models}
  gem.homepage      = "https://github.com/unboxed/publishing_logic"

  gem.files         = `git ls-files`.split($\)
  gem.executables   = gem.files.grep(%r{^bin/}).map{ |f| File.basename(f) }
  gem.test_files    = gem.files.grep(%r{^(test|spec|features)/})
  gem.name          = "publishing_logic"
  gem.require_paths = ["lib"]
  gem.version       = File.exist?('VERSION') ? File.read('VERSION') : ""

  gem.required_ruby_version = '>= 4.0.1'

  gem.add_development_dependency 'rake', '~> 13.2'
  gem.add_development_dependency 'rspec', '~> 3.13'
  gem.add_development_dependency 'rspec-rails', '>= 8.0'
  gem.add_development_dependency 'activesupport', '>= 8.0'
  gem.add_development_dependency 'activerecord', '>= 8.0'
  gem.add_development_dependency 'database_cleaner-active_record', '~> 2.2'
  gem.add_development_dependency 'sqlite3', '~> 2.5'
end
