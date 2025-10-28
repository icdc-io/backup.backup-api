require 'rails_helper'

RSpec.describe Job, :aggregate_failures do
  let(:user) { create(:user) }
  let(:namespace) { create(:namespace) }
  let(:storage) { create(:storage, :s3) }
  let(:instance) { create(:compute_instance) }
  let(:provider) { create(:provider) }
  let(:schedule) { create(:schedule) }

  let(:valid_attributes) do
    {
      name:      'job-1',
      action:    'backup',
      status:    'queued',
      type:      "Job::Schedule",
      namespace:,
      user:,
      storage:,
      instance:,
      provider:,
      schedule:
    }
  end

  let(:job) { described_class.new(valid_attributes) }

  it "is valid with valid attributes" do
    expect(job.valid?).to be(true)
    expect(create(:job)&.valid?).to be(true)
  end
end
