require 'rails_helper'

RSpec.describe Storage do
  let(:user) { create(:user) }
  let(:namespace) { create(:namespace) }

  describe "validations" do
    context "when storage_type is 'local'" do
      let(:valid_local_attributes) do
        {
          name:         "Local Storage",
          storage_type: "local",
          local_path:   "/path/to/local",
          user:,
          namespace:
        }
      end

      it "is valid with valid attributes for local storage" do
        storage = described_class.new(valid_local_attributes)
        expect(storage).to be_valid
      end

      it "is invalid without a local_path" do
        storage = described_class.new(valid_local_attributes.merge(local_path: nil))
        expect(storage).not_to be_valid
        expect(storage.errors[:local_path]).to include("can't be blank")
      end

      it "does not require S3 fields" do
        storage = described_class.new(valid_local_attributes.merge(
                                        s3_endpoint:   nil,
                                        s3_bucket:     nil,
                                        s3_access_key: nil,
                                        s3_secret_key: nil,
                                        s3_region:     nil
                                      ))
        expect(storage).to be_valid
      end
    end

    context "when storage_type is 's3'" do
      let(:valid_s3_attributes) do
        {
          name:          "S3 Storage",
          storage_type:  "s3",
          s3_endpoint:   "https://s3.amazonaws.com",
          s3_bucket:     "my-bucket",
          s3_access_key: "access-key",
          s3_secret_key: "secret-key",
          s3_region:     "us-east-1",
          user:,
          namespace:
        }
      end

      it "is valid with valid attributes for S3 storage" do
        storage = described_class.new(valid_s3_attributes)
        expect(storage).to be_valid
      end

      it "is invalid if any S3 field is missing" do
        %i[s3_endpoint s3_bucket s3_access_key s3_secret_key s3_region].each do |field|
          invalid_attributes = valid_s3_attributes.merge(field => nil)
          storage = described_class.new(invalid_attributes)
          expect(storage).not_to be_valid
          expect(storage.errors[field]).to include("can't be blank"),
                                           "Expected validation to fail when #{field} is missing"
        end
      end

      it "does not require local_path" do
        storage = described_class.new(valid_s3_attributes.merge(local_path: nil))
        expect(storage).to be_valid
      end
    end

    context "when required fields are missing" do
      it "is invalid without a name" do
        storage = described_class.new(storage_type: "local", local_path: "/path",
                                      user:, namespace:)
        storage.name = nil
        expect(storage).not_to be_valid
        expect(storage.errors[:name]).to include("can't be blank")
      end

      it "is invalid without a storage_type" do
        storage = described_class.new(name: "Unnamed Storage", local_path: "/path",
                                      user:, namespace:)
        storage.storage_type = nil
        expect(storage).not_to be_valid
        expect(storage.errors[:storage_type]).to include("can't be blank")
      end
    end
  end

  describe "#clear_unused_fields" do
    context "when storage_type is 's3'" do
      it "clears local_path before saving" do
        storage = described_class.create!(
          name:          "S3 Storage",
          storage_type:  "s3",
          local_path:    "/should/be/cleared",
          s3_endpoint:   "https://s3.amazonaws.com",
          s3_bucket:     "my-bucket",
          s3_access_key: "access-key",
          s3_secret_key: "secret-key",
          s3_region:     "us-east-1",
          user:,
          namespace:
        )
        expect(storage.local_path).to be_nil
      end
    end

    context "when storage_type is 'local'" do
      it "clears S3 fields before saving" do
        storage = described_class.create!(
          name:          "Local Storage",
          storage_type:  "local",
          local_path:    "/path/to/local",
          s3_endpoint:   "https://s3.amazonaws.com",
          s3_bucket:     "my-bucket",
          s3_access_key: "access-key",
          s3_secret_key: "secret-key",
          s3_region:     "us-east-1",
          user:,
          namespace:
        )
        expect(storage.s3_endpoint).to be_nil
        expect(storage.s3_bucket).to be_nil
        expect(storage.s3_access_key).to be_nil
        expect(storage.s3_secret_key).to be_nil
        expect(storage.s3_region).to be_nil
      end
    end

    context "when storage_type is unsupported" do
      it "does not save a record with an unsupported storage_type" do
        storage = described_class.new(name: "Unsupported Storage",
                                      storage_type: "unsupported", user:, namespace:)
        expect(storage).not_to be_valid
        expect(storage.errors[:storage_type]).to include("is unsupported unsupported")
      end
    end
  end
end
