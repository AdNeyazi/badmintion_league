# frozen_string_literal: true

class MatchesController < LeagueController
  def index
    @matches = Match.where(winner_id: current_user.player_ids)
                    .recent_first
                    .includes(:winner, :loser)
  end

  def new
    @match = Match.new
    load_players_for_form
  end

  def create
    @match = Match.new
    load_players_for_form

    winner = find_owned_player(params.dig(:match, :winner_id))
    loser = find_owned_player(params.dig(:match, :loser_id))

    if winner.nil? || loser.nil?
      @match.errors.add(:base, "Choose two players from your list.")
      render :new, status: :unprocessable_entity
      return
    end

    @match.winner = winner
    @match.loser = loser

    if @match.save
      redirect_to matches_path, notice: "Match was recorded."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def load_players_for_form
    @players = current_user.players.order(:name)
  end

  def find_owned_player(id)
    return if id.blank?

    current_user.players.find_by(id: id)
  end
end
