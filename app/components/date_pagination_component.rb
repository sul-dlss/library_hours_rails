# frozen_string_literal: true

# Previous/next week navigation for the displayed date range
class DatePaginationComponent < ViewComponent::Base
  delegate :params, to: :helpers

  attr_reader :range

  def initialize(range:)
    super()
    @range = range
  end

  def previous_week
    return if range.begin.before?(24.months.ago)

    (range.begin - 1.week + 1.day)
  end

  def next_week
    return if range.end.after?(18.months.from_now)

    (range.begin + 1.week + 1.day)
  end
end
