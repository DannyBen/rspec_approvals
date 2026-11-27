lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'rspec_approvals/version'

Gem::Specification.new do |s|
  s.name        = 'rspec_approvals'
  s.version     = RSpecApprovals::VERSION
  s.summary     = 'Interactive RSpec Approvals'
  s.description = 'Automatic interactive approvals for rspec'
  s.authors     = ['Danny Ben Shitrit']
  s.email       = 'db@dannyben.com'
  s.files       = Dir['README.md', 'lib/**/*.*']
  s.homepage    = 'https://github.com/DannyBen/rspec_approvals'
  s.license     = 'MIT'
  s.required_ruby_version = '>= 3.1'

  s.add_dependency 'colsole', '~> 1.0'
  s.add_dependency 'diffy', '~> 3.4'
  s.add_dependency 'strings-ansi', '~> 0.2'
  # did_you_mean is a default gem for Ruby 3.3 or before.
  # s.add_dependency 'did_you_mean'

  s.metadata = {
    'bug_tracker_uri'       => 'https://github.com/dannyben/rspec_approvals/issues',
    'changelog_uri'         => 'https://github.com/dannyben/rspec_approvals/blob/master/CHANGELOG.md',
    'source_code_uri'       => 'https://github.com/dannyben/rspec_approvals',
    'rubygems_mfa_required' => 'true',
  }
end
