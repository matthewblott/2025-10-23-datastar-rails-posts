30.times do |n|
  Post.create!(title: "Post # #{n}", body: Faker::Lorem.sentences(number: 20).join(" "))
end
