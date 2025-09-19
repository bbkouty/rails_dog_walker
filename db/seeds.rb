# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'faker'

City.destroy_all
Dogsitter.destroy_all
Dog.destroy_all
Stroll.destroy_all

puts "🌍 Création des villes..."

guinea_cities = [
  "Conakry", "Labé", "Kankan", "Kindia", "Boké",
  "Nzérékoré", "Faranah", "Mamou", "Kissidougou", "Macenta",
  "Pita", "Dabola", "Siguiri", "Dalaba", "Koubia",
  "Mali", "Tougué", "Gaoual", "Fria", "Coyah"
]

cities = guinea_cities.map { |city_name| City.create!(city_name: city_name) }

puts "👩‍🦱 Création des dogsitters..."
50.times do
  Dogsitter.create!(
    name: Faker::Name.first_name,
    city: cities.sample
  )
end

puts "🐶 Création des chiens..."
60.times do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    city: cities.sample
  )
end

puts "🚶 Création des promenades..."
100.times do
  Stroll.create!(
    dogsitter: Dogsitter.all.sample,
    dog: Dog.all.sample
  )
end

puts "✅ Seed terminée avec succès !"
