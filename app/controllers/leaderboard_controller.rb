# frozen_string_literal: true

class LeaderboardController < LeagueController
  def index
    @players = ranked_players
  end

  private

  def ranked_players
    players = current_user.players.includes(:won_matches, :lost_matches).to_a

    players.sort_by do |player|
      wins = player.won_matches.size
      losses = player.lost_matches.size
      [ -wins, losses, player.name.to_s.downcase ]
    end
  end
end
