# frozen_string_literal: true

# Runs every test:  bundle exec ruby test/run.rb
Dir[File.join(__dir__, "*_test.rb")].sort.each { |file| require file }
