require 'rails_helper'

RSpec.describe Provider, :aggregate_failures do
  # id: 100
  # name: ovirt-1
  # created_at: 2025-06-03T14:14:03.992Z
  # updated_at: 2025-06-03T14:14:03.992Z

  let(:valid_attributes) { { name: 'ovirt-provider' } }
  let(:provider) { described_class.new(valid_attributes) }

  it "is valid with valid attributes" do
    expect(provider.valid?).to be(true)
    expect(create(:provider)&.valid?).to be(true)
  end

  it "validates name presence" do
    provider.name = ""
    expect(provider.valid?).to be(false)
    provider.name = nil
    expect(provider.valid?).to be(false)
  end

  it "validates name uniqueness" do
    create(:provider, name: provider.name)
    expect(provider.valid?).to be(false)
  end
end
