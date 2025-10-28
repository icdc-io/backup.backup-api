require "rails_helper"

RSpec.describe User, :aggregate_failures do
  # id: 100
  # username: user@example.com
  # created_at: 2025-06-03T14:14:03.992Z
  # updated_at: 2025-06-03T14:14:03.992Z

  let(:valid_attributes) { { username: "username" } }
  let(:user)             { described_class.new(valid_attributes) }

  it "is valid with valid attributes" do
    expect(user.valid?).to be(true)
    expect(create(:user)&.valid?).to be(true)
  end

  it "validates username presence" do
    user.username = ""
    expect(user.valid?).to be(false)
    user.username = nil
    expect(user.valid?).to be(false)
  end

  it "validates username uniqueness" do
    create(:user, username: user.username)
    expect(user.valid?).to be(false)
  end
end
