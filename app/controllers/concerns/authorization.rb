module Authorization
  extend ActiveSupport::Concern

  included do
    before_action :authorize

    attr_reader :user, :user_id, :namespace, :namespace_id, :role
  end

  def authorize
    return render_error(message: "Unauthorized", status: 401, code: "EBA001") unless set_user? && set_namespace? && set_role?

    # Call authorize_user from rbac-ruby gem
    # (used in ActiveRecord::Base.rbac_filtered)
    authorize_user(role:, user_id:, namespace_id:)
  rescue => error; render_error_unhandled(code: "EBA002", error:)
  end

  def set_user?
    username = request.headers["X-Auth-User"]
    return false unless username

    @user = User.find_or_create_by(username:)
    @user_id = user.id

    true
  end

  def set_namespace?
    name = request.headers["X-Auth-Account"]
    return false unless name

    @namespace = Namespace.find_by(name:)

    return false unless @namespace

    @namespace_id = namespace.id

    true
  end

  def set_role?
    @role = request.headers["X-Auth-Role"]
    return false unless @role

    true
  end
end
