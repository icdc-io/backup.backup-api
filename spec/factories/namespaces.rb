FactoryBot.define do
  factory :namespace do
    sequence(:name) { |n| "acc#{n}" }
  end
end
