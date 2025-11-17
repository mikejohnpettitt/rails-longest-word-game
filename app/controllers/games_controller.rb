require "open-uri"
require "json"

class GamesController < ApplicationController
def init
  @letters = []
  @response = ""
end
  def new
    @letters = []
    10.times do
      @letters << ("A".."Z").to_a.sample
    end
  end

  def score
    # raise
    @response = return_message(params[:word], params[:letters].chars)
    # @response = params[:word]
    # @response = params[:letters]
  end

  def check_dict?(word)
     JSON.parse(URI.parse("https://dictionary.lewagon.com/#{word}").read)["found"]
  end

  def check_grid?(attempt, grid)
    valid = true
    check_grid = grid
    attempt.upcase.chars.each do |letter|
      if check_grid.include?(letter)
        check_grid.delete_at(check_grid.index(letter))
      else
        valid = false
      end
    end
    valid
  end


  def return_message(attempt, grid)
    messages = {
    0 => "Congratulations! #{attempt.upcase} is a valid English word.",
    1 => "Sorry but #{attempt.upcase} doesn't seem to be a valid English word.",
    2 => "Sorry but #{attempt.upcase} can't be build out of #{grid.join(", ")}",
    3 => "Sorry but #{attempt.upcase} can't be build out of #{grid.join(", ")}"
  }
    message = ""
  if check_grid?(attempt, grid)
    check_dict?(attempt) ? message = messages[0] : message = messages[1]
  else
    check_dict?(attempt) ? message = messages[2] : message = messages[3]
  end
  message
  end
end
