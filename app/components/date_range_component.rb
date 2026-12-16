# frozen_string_literal: true

# Card with date pagination and a date jump form for a range of dates
class DateRangeComponent < ViewComponent::Base
  attr_reader :range, :scope

  def initialize(range:, scope: nil)
    super()
    @range = range
    @scope = scope
  end
end
