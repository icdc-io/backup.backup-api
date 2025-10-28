require 'rails_helper'

RSpec.describe Schedule, :aggregate_failures do
  let(:user) { create(:user) }
  let(:namespace) { create(:namespace) }

  let(:valid_attributes) do
    {
      name:        'schedule-1',
      description: 'Hourly vm backup',
      run_at:      1.hour.from_now,
      repeat:      60,
      namespace:,
      user:
    }
  end
  let(:schedule) { described_class.new(valid_attributes) }

  let(:backup_job) do
    create(:job, :template,
           namespace:,
           user:,
           action:    'backup',
           status:    'template',
           instance:,
           provider:,
           storage:,
           schedule:)
  end
  let(:provider) { create(:provider) }
  let(:instance) { create(:compute_instance) }
  let(:storage) { create(:storage, :s3) }

  it "is valid with valid attributes" do
    expect(schedule.valid?).to be(true)
    expect(create(:schedule)&.valid?).to be(true)
  end

  it "is enabled by default" do
    expect(schedule.enabled).to be(true)
  end
end
