# frozen_string_literal: true

# Previous/next week navigation for the displayed date range
class DatePaginationComponent < ViewComponent::Base
  delegate :params, to: :helpers

  attr_reader :range

  def initialize(range:)
    super()
    @range = range
  end
end
