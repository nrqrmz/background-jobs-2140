class FakeJob < ApplicationJob
  queue_as :default

  # this background job is taking 5 seconds
  def perform
    characters = %w[| / - \\]

    puts "I'm starting the fake job\n\n" # \n stands a new line

    50.times do |i|
      sleep(0.1)
      print "\rLoading data #{characters[i % 4]}" # \r stands for a carriage return
    end

    puts "\rOK I'm done now loading data!\n\n"
  end
end
