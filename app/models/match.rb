class Match < ApplicationRecord
  belongs_to :winner, class_name: 'Player'
  belongs_to :loser,  class_name: 'Player'

  validate :players_must_differ
  validate :winner_and_loser_same_user

  before_validation :set_played_at, on: :create

  scope :recent_first, -> { order(played_at: :desc) }

  private

  def set_played_at
    self.played_at ||= Time.current
  end

  def players_must_differ
    errors.add(:base, "Winner and loser must be different players") if winner_id == loser_id
  end

  def winner_and_loser_same_user
    return if winner_id.blank? || loser_id.blank?
    return unless winner && loser

    return if winner.user_id == loser.user_id

    errors.add(:base, "Both players must belong to the same account.")
  end
end