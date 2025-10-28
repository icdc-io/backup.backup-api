class ApplicationController < ActionController::API
  include ErrorHandler
  include Authorization
  include ResponseHeaders
end
