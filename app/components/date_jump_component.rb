# frozen_string_literal: true

# Form for jumping to a specific date, quarter, or holiday
class DateJumpComponent < ViewComponent::Base
  delegate :can?, :params, to: :helpers
end
