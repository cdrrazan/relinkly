# Rake tasks for the Relinkly gem
#
# Provides tasks for running tests, building the gem, and releasing.

require "bundler/gem_tasks"
require "rspec/core/rake_task"

# Define the spec task for running tests
RSpec::Core::RakeTask.new(:spec)

# Set the default task to run specs
task :default => :spec
