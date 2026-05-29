# frozen_string_literal: true

# Updates backstage passes, which gain value faster near the concert.
# After the concert date passes, their quality drops to zero.
class BackstagePassUpdater < ItemUpdater
  FIVE_DAYS_OR_LESS = 5
  TEN_DAYS_OR_LESS = 10
  DEFAULT_QUALITY_INCREASE = 1
  TEN_DAYS_OR_LESS_QUALITY_INCREASE = 2
  FIVE_DAYS_OR_LESS_QUALITY_INCREASE = 3
  CONCERT_ENDED_QUALITY = 0

  private

  def next_quality
    return CONCERT_ENDED_QUALITY if sell_by_date_passed?

    quality_within_bounds(item.quality + quality_change)
  end

  def quality_change
    return FIVE_DAYS_OR_LESS_QUALITY_INCREASE if item.sell_in <= FIVE_DAYS_OR_LESS
    return TEN_DAYS_OR_LESS_QUALITY_INCREASE if item.sell_in <= TEN_DAYS_OR_LESS

    DEFAULT_QUALITY_INCREASE
  end
end
