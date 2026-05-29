# frozen_string_literal: true

# Updates conjured items, which degrade twice as fast as normal items.
# Quality is still bounded by the shared minimum.
class ConjuredItemUpdater < ItemUpdater
  DAILY_QUALITY_CHANGE = -2
  EXPIRED_QUALITY_CHANGE = -4

  private

  def quality_change
    sell_by_date_passed? ? EXPIRED_QUALITY_CHANGE : DAILY_QUALITY_CHANGE
  end
end
