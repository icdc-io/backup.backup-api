FactoryBot.define do
  factory :schedule do
    sequence(:name) { |ndx| "schedule-#{ndx}" }
    description { "" }
    run_at { "2025-09-24 20:30:50" }
    repeat { 60 }
    enabled { true }
    namespace
    user
  end
end
