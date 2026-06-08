# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.destroy_all
Editor.destroy_all
Post.destroy_all

user1 = User.create!(
  name: "Ahmed",
  email: "ahmed@test.com"
)

user2 = User.create!(
  name: "Ali",
  email: "ali@test.com"
)

editor1 = Editor.create!(
  name: "Editor One",
  email: "editor1@test.com"
)

editor2 = Editor.create!(
  name: "Editor Two",
  email: "editor2@test.com"
)

post1 = Post.create!(
  title: "First Post",
  body: "Sample body",
  user: user1,
  creator: user1
)

post2 = Post.create!(
  title: "Second Post",
  body: "Another body",
  user: user2,
  creator: user2
)

post1.editors << editor1
post1.editors << editor2
post2.editors << editor1