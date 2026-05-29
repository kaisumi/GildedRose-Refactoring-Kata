# frozen_string_literal: true

# Updates backstage passes, which gain value faster near the concert.
# After the concert date passes, their quality drops to zero.
class BackstagePassUpdater < ItemUpdater
  private

  def next_quality
    return MIN_QUALITY if sell_by_date_passed?

    quality_within_bounds(item.quality + quality_change)
  end

  def quality_change
    return 3 if item.sell_in <= 5
    return 2 if item.sell_in <= 10

    1
  end
end
