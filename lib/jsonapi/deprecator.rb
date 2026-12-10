module JSONAPI
  # Rails 7.2 removed the ActiveSupport::Deprecation singleton (and its class-level #warn);
  # ActiveSupport.deprecator exists from Rails 7.1. Fall back to the singleton on older Rails.
  def self.deprecator
    @deprecator ||= ActiveSupport.respond_to?(:deprecator) ? ActiveSupport.deprecator : ActiveSupport::Deprecation
  end
end
