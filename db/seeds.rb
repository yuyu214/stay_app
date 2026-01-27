# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Room.create!(
  name: "大阪テストルーム",
  description: "大阪にあるテスト用の宿泊施設です",
  price: 10000,
  address: "大阪市中央区",
  image: "room/default-image.png"
)

Room.create!(
  name: "京都テストルーム",
  description: "京都にあるテスト用の宿泊施設です",
  price: 11000,
  address: "京都市下京区",
  image: "room/default-image.png"
)

Room.create!(
  name: "札幌テストルーム",
  description: "札幌にあるテスト用の宿泊施設です",
  price: 9000,
  address: "札幌市中央区",
  image: "room/default-image.png"
)
