FactoryBot.define do
  factory :job do
    sequence(:name) { |n| "job-#{n}" }
    phase { "" }
    status { "queued" }
    type { "Job::Schedule" }
    action { "backup" }
    storage factory: %i[storage s3]
    instance factory: %i[compute_instance]
    user
    namespace
    provider
    schedule

    trait :template do
      type { "Job::Template" }
    end

    trait :schedule do
      type { "Job::Schedule" }
    end
  end
end
