require "rails_helper"

RSpec.describe Namespace, :aggregate_failures do
  # id: 100
  # name: acc1
  # created_at: 2025-06-03T14:14:03.992Z
  # updated_at: 2025-06-03T14:14:03.992Z

  let(:valid_attributes) { { name: "acc" } }
  let(:namespace) { described_class.new(valid_attributes) }

  it "is valid with valid attributes" do
    expect(namespace.valid?).to be(true)
    expect(create(:namespace)&.valid?).to be(true)
  end

  it "validates name presence" do
    namespace.name = ""
    expect(namespace.valid?).to be(false)
    namespace.name = nil
    expect(namespace.valid?).to be(false)
  end

  it "validates username uniqueness" do
    create(:namespace, name: namespace.name)
    expect(namespace.valid?).to be(false)
  end
end
