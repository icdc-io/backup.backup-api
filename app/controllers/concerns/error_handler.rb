module ErrorHandler
  extend ActiveSupport::Concern

  def render_error(**args)
    args[:message] = translate_message(args[:message])

    json = args.slice(:message, :status, :code, :errors)
    render json:, status: args[:status]
  end

  def render_error_unhandled(code:, error:)
    status = ActionDispatch::ExceptionWrapper
             .status_code_for_exception(error.class.name)

    return render_error(message: error.message, status:, code:) unless status.in? 400...500

    log_error(code:, error:)
    render_error(message: "Error", status:, code:)
  end

  def log_error(code:, error:)
    logger = Rails.logger
    logger.error code
    logger.error error.class.name
    logger.error error.message
    logger.error error.backtrace.join("\n")
  end

  def locale
    @locale ||= http_accept_language
                .compatible_language_from(I18n.available_locales)
  end

  def translate_message(message)
    I18n.t(
      "controllers.errors.messages.#{message.parameterize(separator: '_')}",
      locale:,
      default: message
    )
  end
end
