FactoryBot.define do
  factory :storage do
    sequence(:name) { |n| "storage#{n}" }
    description { "" }
    user
    namespace

    trait :local do
      storage_type { "local" }
      local_path { "/path/to/local/storage" }
    end

    trait :s3 do
      storage_type { "s3" }
      s3_endpoint { "https://s3.example.com" }
      s3_bucket { "my-bucket" }
      s3_access_key { "access-key" }
      s3_secret_key { "secret-key" }
      s3_region { "us-east-1" }
    end
  end
end
