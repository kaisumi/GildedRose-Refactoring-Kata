# frozen_string_literal: true

# Base class for item-specific quality update rules.
# Provides shared quality bounds and sell-in helpers for concrete updaters.
class ItemUpdater
  MAX_QUALITY = 50
  MIN_QUALITY = 0
  DAILY_SELL_IN_CHANGE = -1
  NORMAL_QUALITY_CHANGE = -1
  EXPIRED_NORMAL_QUALITY_CHANGE = -2
  SELL_BY_DATE = 0

  def initialize(item)
    @item = item
  end

  def update
    item.quality = next_quality
    item.sell_in = next_sell_in
  end

  private

  attr_reader :item

  def next_quality
    quality_within_bounds(item.quality + quality_change)
  end

  def next_sell_in
    item.sell_in + DAILY_SELL_IN_CHANGE
  end

  def quality_change
    sell_by_date_passed? ? EXPIRED_NORMAL_QUALITY_CHANGE : NORMAL_QUALITY_CHANGE
  end

  def quality_within_bounds(quality)
    [[quality, MIN_QUALITY].max, MAX_QUALITY].min
  end

  def sell_by_date_passed?
    item.sell_in <= SELL_BY_DATE
  end
end
