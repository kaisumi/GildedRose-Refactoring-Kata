# frozen_string_literal: true

# Updates Aged Brie, whose quality increases as it ages.
# Quality is still capped by the shared maximum.
class AgedBrieUpdater < ItemUpdater
  private

  def quality_change
    sell_by_date_passed? ? 2 : 1
  end
end
