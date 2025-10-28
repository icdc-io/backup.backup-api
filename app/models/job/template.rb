class Job
  class Template < Job
    def self.create_with_instance(params)
      instance = ComputeInstance.find_or_create_by(params.delete(:instance))
      schedule = ::Schedule.find(params.delete(:schedule_id))
      create(params.merge(instance:, schedule:, status: "template"))
    end
  end
end
