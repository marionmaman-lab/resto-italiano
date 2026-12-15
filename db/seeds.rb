# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Nettoyage de la base..."
Line.destroy_all
Dish.destroy_all
Restaurant.destroy_all

puts "Création des plats..."
dishes = {}
[
  ["Bruschetta", "antipasti", "Pain grillé, tomates fraîches, basilic"],
  ["Burrata", "antipasti", "Burrata crémeuse, tomates cerises, huile d'olive"],
  ["Caprese", "antipasti", "Tomates, mozzarella, basilic"],
  ["Margherita", "pizze", "Tomate, mozzarella, basilic"],
  ["Reine", "pizze", "Tomate, mozzarella, jambon, champignons"],
  ["Diavola", "pizze", "Tomate, mozzarella, salami piquant"],
  ["Quattro formaggi", "pizze", "Mozzarella, gorgonzola, parmesan, chèvre"],
  ["Spaghetti carbonara", "pasta", "Spaghetti, œuf, pecorino, guanciale"],
  ["Penne arrabbiata", "pasta", "Penne, sauce tomate pimentée, ail"],
  ["Lasagnes", "pasta", "Lasagnes à la bolognaise gratinées"],
  ["Tiramisu", "dolci", "Mascarpone, café, cacao"],
  ["Panna cotta", "dolci", "Crème vanille, coulis de fruits rouges"],
  ["Limonata", "boissons", "Limonade italienne"],
  ["San Pellegrino", "boissons", "Eau pétillante 50 cl"]
].each do |name, category, description|
  dishes[name] = Dish.create!(name: name, category: category, description: description)
  puts "  plat : #{name} (#{category})"
end

puts "Création des restaurants et de leurs cartes..."
restaurants = [
  {
    name: "Chez Roma", city: "Paris",
    carte: [
      ["Bruschetta", 7.5, nil],
      ["Burrata", 11, nil],
      ["Margherita", 11.5, "plat du jour"],
      ["Spaghetti carbonara", 14, nil],
      ["Tiramisu", 7, nil],
      ["Panna cotta", 6.5, nil],
      ["Limonata", 4, nil]
    ]
  },
  {
    name: "Napoli Express", city: "Lyon",
    carte: [
      ["Caprese", 9, "sans gluten"],
      ["Margherita", 10, nil],
      ["Diavola", 13, "piquant"],
      ["Lasagnes", 14.5, nil],
      ["Penne arrabbiata", 12.5, "végétarien"],
      ["Panna cotta", 6, nil],
      ["San Pellegrino", 3.5, nil]
    ]
  },
  {
    name: "Milano Bistrot", city: "Marseille",
    carte: [
      ["Bruschetta", 8, nil],
      ["Quattro formaggi", 13.5, nil],
      ["Reine", 12.5, nil],
      ["Spaghetti carbonara", 15, nil],
      ["Tiramisu", 7.5, "fait maison"],
      ["Limonata", 4.5, nil],
      ["Penne arrabbiata", 13, "végétarien"]
    ]
  }
]

restaurants.each do |data|
  restaurant = Restaurant.create!(name: data[:name], city: data[:city])
  puts "  restaurant : #{restaurant.name} (#{restaurant.city})"
  data[:carte].each do |dish_name, price, note|
    Line.create!(restaurant: restaurant, dish: dishes[dish_name], price: price, note: note)
    puts "    #{dish_name} : #{price} euros"
  end
end

puts "Terminé : #{Restaurant.count} restaurants, #{Dish.count} plats, #{Line.count} lignes de carte."
