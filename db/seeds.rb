require 'faker'

puts "Nettoyage de la base..."
Attendance.destroy_all
Event.destroy_all
User.destroy_all

puts "Création des utilisateurs..."
10.times do
  User.create!(
    email: Faker::Internet.unique.email(domain: 'yopmail.com'),
    encrypted_password: Faker::Internet.password(min_length: 10),
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    description: Faker::Lorem.paragraph(sentence_count: 2)
  )
end

users = User.all
puts "#{users.count} utilisateurs créés."

