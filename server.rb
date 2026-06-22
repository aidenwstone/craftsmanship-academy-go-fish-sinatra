require 'sinatra'
require_relative 'lib/game'
require_relative 'lib/player'

class Server < Sinatra::Base
  enable :sessions
  def self.game
    @@game ||= Game.new # rubocop:disable Style/ClassVars
  end

  def self.reset!
    @@game = nil # rubocop:disable Style/ClassVars
  end
end
