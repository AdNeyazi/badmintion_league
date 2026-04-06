class Player < ApplicationRecord
  belongs_to :user

  has_many :won_matches,  class_name: 'Match', foreign_key: :winner_id, dependent: :destroy
  has_many :lost_matches, class_name: 'Match', foreign_key: :loser_id,  dependent: :destroy

  validates :name, presence: true, uniqueness: { scope: :user_id }

  def wins          = won_matches.count
  def losses        = lost_matches.count
  def total_matches = wins + losses
end