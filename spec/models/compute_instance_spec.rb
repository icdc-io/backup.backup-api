require 'rails_helper'

RSpec.describe ComputeInstance, :aggregate_failures do
  let(:valid_attributes) do
    {
      name:        "acc_vm-name-ndx-01",
      compute_ref: "2100000000003",
      ovirt_ref:   "uuid-uuid-uuid-uuid"
    }
  end

  let(:compute_instance) { described_class.new(valid_attributes) }

  it "is valid with valid attributes" do
    instance = described_class.new(valid_attributes)
    expect(instance).to be_valid
    expect(create(:compute_instance)&.valid?).to be(true)
  end

  it "is invalid without or empty name" do
    instance = described_class.new(valid_attributes.except(:name))
    expect(instance).not_to be_valid

    instance = described_class.new(valid_attributes.merge(name: ""))
    expect(instance).not_to be_valid
  end

  it "is invalid without or empty compute_ref" do
    instance = described_class.new(valid_attributes.except(:compute_ref))
    expect(instance).not_to be_valid

    instance = described_class.new(valid_attributes.merge(compute_ref: ""))
    expect(instance).not_to be_valid
  end

  it "is invalid without or empty ovirt_ref" do
    instance = described_class.new(valid_attributes.except(:ovirt_ref))
    expect(instance).not_to be_valid

    instance = described_class.new(valid_attributes.merge(ovirt_ref: ""))
    expect(instance).not_to be_valid
  end

  it "validates uniqueness of name" do
    create(:compute_instance, name: compute_instance.name)
    expect(compute_instance.valid?).to be(false)
  end

  it "validates uniqueness of ovirt_ref" do
    create(:compute_instance, ovirt_ref: compute_instance.ovirt_ref)
    expect(compute_instance.valid?).to be(false)
  end

  it "validates uniqueness of compute_ref" do
    create(:compute_instance, compute_ref: compute_instance.compute_ref)
    expect(compute_instance.valid?).to be(false)
  end
end
