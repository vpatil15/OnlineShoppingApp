# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Book.create([
  {
    title: 'The Ruby Way',
    author: 'Hal Fulton',
    description: 'Comprehensive guide to Ruby programming.',
    price: 39.99,
    image_url: 'https://covers.openlibrary.org/b/id/10523362-L.jpg'
  },
  {
    title: 'Eloquent Ruby',
    author: 'Russ Olsen',
    description: 'Write idiomatic Ruby code with ease.',
    price: 29.99,
    image_url: 'https://covers.openlibrary.org/b/id/10523363-L.jpg'
  },
  {
    title: 'Practical Object-Oriented Design',
    author: 'Sandi Metz',
    description: 'Best practices for OOP in Ruby.',
    price: 34.99,
    image_url: 'https://covers.openlibrary.org/b/id/10523364-L.jpg'
  }
])

Item.create([
  {
    name: 'Wireless Mouse',
    description: 'Ergonomic wireless mouse with adjustable DPI.',
    price: 19.99,
    image_url: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8'
  },
  {
    name: 'Bluetooth Speaker',
    description: 'Portable speaker with deep bass and long battery life.',
    price: 29.99,
    image_url: 'https://images.unsplash.com/photo-1519125323398-675f0ddb6308'
  },
  {
    name: 'Water Bottle',
    description: 'Insulated stainless steel water bottle, 1L.',
    price: 15.49,
    image_url: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f'
  },
  {
    name: 'Notebook',
    description: 'Hardcover ruled notebook, 200 pages.',
    price: 7.99,
    image_url: 'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2'
  }
])
