FactoryBot.define do
  factory :compute_instance do
    sequence(:name) { |n| "compute-instance-#{n}" }
    sequence(:compute_ref) { |n| "21000000000#{n}" }
    sequence(:ovirt_ref) { |n| "uuid-uuid-uuid-uui#{n}" }
  end
end
