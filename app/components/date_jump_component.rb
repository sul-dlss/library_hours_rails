# frozen_string_literal: true

# Form for jumping to a specific date, quarter, or holiday
class DateJumpComponent < ViewComponent::Base
  delegate :can?, :params, to: :helpers

  def initialize(scope:, terms:)
    super()
    @scope = scope
    @terms = terms
  end

  attr_reader :scope, :terms

  def jump_url(**)
    return root_url(**) if scope.blank?

    polymorphic_url(scope, **)
  end
end
