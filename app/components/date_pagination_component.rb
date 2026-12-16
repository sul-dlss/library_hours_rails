# frozen_string_literal: true

# Previous/next week navigation for the displayed date range
class DatePaginationComponent < ViewComponent::Base
  delegate :params, to: :helpers

  attr_reader :range, :scope

  def initialize(range:, scope:)
    super()
    @range = range
    @scope = scope
  end

  def previous_week
    return if range.begin.before?(24.months.ago)

    (range.begin - 1.week + 1.day)
  end

  def next_week
    return if range.end.after?(18.months.from_now)

    (range.begin + 1.week + 1.day)
  end

  def week_url(**)
    return root_url(**) if scope.blank?

    polymorphic_url(scope, **)
  end
end
