# Spec helper for RSpec tests
#
# Sets up the load path and requires the relinkly gem
# so that all tests can access the gem's classes and methods.

$LOAD_PATH.unshift File.expand_path("../../lib", __FILE__)
require "relinkly"
