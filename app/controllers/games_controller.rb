require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end

  def score
    @word = params[:word].upcase
    @letters = params[:letters].split
    @in_grid = @word.chars.all? { |letter| @word.count(letter) <= @letters.count(letter) }
    @english = @in_grid && english_word?(@word)
  end

  private

  def english_word?(word)
    response = URI.parse("https://dictionary.lewagon.com/#{word}").read
    json = JSON.parse(response)
    json["found"]
  end
end
