FactoryBot.define do
  factory :provider do
    sequence(:name) { |n| "ovirt-#{n}" }
  end
end
