# frozen_string_literal: true

# Updates Aged Brie, whose quality increases as it ages.
# Quality is still capped by the shared maximum.
class AgedBrieUpdater < ItemUpdater
  DAILY_QUALITY_INCREASE = 1
  EXPIRED_QUALITY_INCREASE = 2

  private

  def quality_change
    sell_by_date_passed? ? EXPIRED_QUALITY_INCREASE : DAILY_QUALITY_INCREASE
  end
end
