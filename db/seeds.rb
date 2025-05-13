# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

user = User.create!(name: "Test User")
program = Program.create!(name: "30-Day Prodigy Plan")

(14..21).each do |day|
  3.times do |i|
    Activity.create!(
      name: "Activity #{i + 1} for Day #{day}",
      description: "Description for activity #{i + 1}",
      day: day,
      program: program
    )
  end
end
