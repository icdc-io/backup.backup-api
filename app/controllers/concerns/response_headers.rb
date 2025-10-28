module ResponseHeaders
  extend ActiveSupport::Concern

  def set_headers
    expose = []
    set_total_count_header(expose:)
    expose_headers(expose:)
  rescue => error; render_error_unhandled(code: "EBA003", error:)
  end

  def set_total_count_header(expose:)
    return unless @total_count

    headers["X-Total-Count"] = @total_count
    expose << "X-Total-Count"
  end

  def expose_headers(expose: [])
    return if expose.empty?

    headers["Access-Control-Expose-Headers"] = expose.join(",")
  end
end
