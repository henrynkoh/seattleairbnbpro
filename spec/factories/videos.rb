FactoryBot.define do
  factory :video do
    co_hosting_tip { nil }
    script { "MyString" }
    video_path { "MyString" }
    thumbnail_path { "MyString" }
    youtube_id { "MyString" }
    status { "MyString" }
  end
end
