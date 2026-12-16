puts "Cleaning database..."

puts "Deleting all bookings"
Booking.destroy_all
puts "All bookings deleted" if Booking.count.zero?

puts "Deleting all rooms"
Room.destroy_all
puts "All rooms deleted" if Room.count.zero?

puts "Deleting all hotels"
Hotel.destroy_all
puts "All hotels deleted" if Hotel.count.zero?

puts "Deleting all users"
User.destroy_all
puts "All users deleted" if User.count.zero?

puts "Database cleaned"

puts "Creating user"
user = User.create!(
  email: "emma@example.com",
  password: "password123"
)
puts "#{user.email} created" if User.first

puts "Creating Hotels"
hotel1 = Hotel.create!(name: "Le Grand Hôtel", address: "15 Rue de Rivoli, Paris")
hotel2 = Hotel.create!(name: "Hôtel des Alpes", address: "8 Avenue de la Gare, Annecy")
hotel3 = Hotel.create!(name: "La Villa Soleil", address: "25 Promenade des Anglais, Nice")
puts "#{Hotel.count} created"

puts "Creating Rooms"
room1 = hotel1.rooms.create!(capacity: 2, price_per_night: 120)
room2 = hotel1.rooms.create!(capacity: 4, price_per_night: 180)
room3 = hotel2.rooms.create!(capacity: 2, price_per_night: 95)
room4 = hotel2.rooms.create!(capacity: 3, price_per_night: 140)
room5 = hotel3.rooms.create!(capacity: 2, price_per_night: 160)
room6 = hotel3.rooms.create!(capacity: 5, price_per_night: 250)
puts "#{Room.count} created"

puts "Creating Bookings"
Booking.create!(room: room1, user: user, starts_at: Date.today + 10.days, ends_at: Date.today + 13.days)
Booking.create!(room: room3, user: user, starts_at: Date.today + 20.days, ends_at: Date.today + 23.days)
puts "#{Booking.count} created"
