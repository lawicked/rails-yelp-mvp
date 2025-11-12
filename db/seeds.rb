# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# 1. Clean the database 🗑️
puts "Cleaning database..."
Restaurant.destroy_all

# 2. Create the instances 🏗️
puts "Creating restaurants..."
Restaurant.create!(name: "Dishoom", address: "7 Boundary St, London E2 7JE", phone_number: "+442074209322", category: "chinese")
puts "Created Dishoom"
Restaurant.create!(name: "Pizza East", address: "56A Shoreditch High St, London E1 6PQ", category: "french")
puts "Created Pizza East"
Restaurant.create!(name: "Warung Sika", address: "Jl. Tanah Barak No.45, Canggu, Kec. Kuta Utara, Kabupaten Badung, Bali 80351
", category: "belgian")
puts "Created Warung Sika"
Restaurant.create!(name: "Mei Mei", address: "Jl. Pantai Batu Bolong Beach No.87, Canggu, Kec. Kuta Utara, Kabupaten Badung, Bali 80361
", phone_number: "+442074209322", category: "chinese")
puts "Created Mei Mei"
Restaurant.create!(name: "Burgerhead", address: "Jl. Pantai Batu Bolong Beach No.87, Canggu, Kec. Kuta Utara, Kabupaten Badung, Bali 80361
", phone_number: "+442074209322", category: "chinese")
puts "Created Burgerhead"
Restaurant.create!(name: "Ottolenghi Islington", address: "Jl. Pantai Batu Bolong Beach No.87, Canggu, Kec. Kuta Utara, Kabupaten Badung, Bali 80361
", phone_number: "+442074209322", category: "japanese")
puts "Created Ottolenghi Islington"

# 3. Display a message 🎉
puts "Finished! Created #{Restaurant.count} restaurants."
