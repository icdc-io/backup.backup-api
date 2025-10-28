class Job
  class Schedule < Job
    def message_payload = job_attributes(as_json(include: %i[storage provider instance]).deep_symbolize_keys).to_json

    private

    def job_attributes(attributes)
      {
        job_id:        attributes[:id],
        action:        attributes[:action],
        provider:      attributes.dig(:provider, :name),
        instance_id:   attributes.dig(:instance, :ovirt_ref),
        instance_name: attributes.dig(:instance, :name),
        storage:       {
          storage_type:  attributes.dig(:storage, :storage_type),
          local_path:    attributes.dig(:storage, :local_path),
          s3_endpoint:   attributes.dig(:storage, :s3_endpoint),
          s3_access_key: attributes.dig(:storage, :s3_access_key),
          s3_secret_key: attributes.dig(:storage, :s3_secret_key),
          s3_bucket:     attributes.dig(:storage, :s3_bucket),
          s3_region:     attributes.dig(:storage, :s3_region)
        }
      }
    end
  end
end
