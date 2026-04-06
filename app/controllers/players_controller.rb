# frozen_string_literal: true

class PlayersController < LeagueController
  def index
    @players = current_user.players.order(:name)
  end

  def new
    @player = current_user.players.build
  end

  def create
    @player = current_user.players.build(player_params)

    if @player.save
      redirect_to players_path, notice: "Player was added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    player = current_user.players.find(params[:id])
    player.destroy
    redirect_to players_path, notice: "Player was removed."
  end

  private

  def player_params
    params.require(:player).permit(:name)
  end
end
