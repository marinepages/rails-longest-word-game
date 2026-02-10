class GamesController < ApplicationController
  def new
    @letters = ('A'..'Z').to_a.sample(10)
  end

  def score
    @letters = params[:letters].to_s.split
    @word = params[:word].upcase

    in_grid = word_in_grid?(@word, @letters)
    english = english_word?(@word)

    if !in_grid
      @message = "Sorry but #{@word} can't be built out of #{@letters.join(', ')}"
      @score = 0
    elsif !english
      @message = "Sorry but #{@word} does not seem to be a valid English word"
      @score = 0
    else
      @message = "Congratulations! #{@word} is a valid English word!"
      @score = @word.length
    end
  end


  def word_in_grid?(word, letters)
    word.chars.all? { |ch| word.count(ch) <= letters.count(ch) }
  end

  def english_word?(word)
    url = "https://wagon-dictionary.herokuapp.com/#{word.downcase}"
    json = URI.open(url).read
    data = JSON.parse(json)
    data["found"] == true
  rescue
    false
  end
end
