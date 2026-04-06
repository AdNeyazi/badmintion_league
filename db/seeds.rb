# frozen_string_literal: true

demo = User.find_or_initialize_by(email: "demo@example.com")
if demo.new_record?
  demo.password = "password123"
  demo.password_confirmation = "password123"
  demo.save!
end

[ "Alex Chen", "Sam Rivera", "Jordan Lee" ].each do |name|
  demo.players.find_or_create_by!(name: name)
end

plist = demo.players.order(:name).to_a
if plist.size >= 2 && !Match.where(winner_id: demo.player_ids).exists?
  Match.create!(winner: plist[0], loser: plist[1], played_at: 2.days.ago)
  Match.create!(winner: plist[2], loser: plist[0], played_at: 1.day.ago)
  Match.create!(winner: plist[1], loser: plist[2], played_at: 12.hours.ago)
end
