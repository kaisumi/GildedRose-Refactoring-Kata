# frozen_string_literal: true

# Base class for item-specific quality update rules.
# Provides shared quality bounds and sell-in helpers for concrete updaters.
class ItemUpdater
  MAX_QUALITY = 50
  MIN_QUALITY = 0

  def initialize(item)
    @item = item
  end

  def update
    update_quality_before_sell_in
    decrease_sell_in
    update_quality_after_sell_in if expired?
  end

  private

  attr_reader :item

  def update_quality_before_sell_in
    decrease_quality(degrade_rate)
  end

  def update_quality_after_sell_in
    decrease_quality(degrade_rate)
  end

  def degrade_rate
    1
  end

  def increase_quality
    item.quality = [item.quality + 1, MAX_QUALITY].min
  end

  def decrease_quality(amount = 1)
    item.quality = [item.quality - amount, MIN_QUALITY].max
  end

  def decrease_sell_in
    item.sell_in = item.sell_in - 1
  end

  def reset_quality
    item.quality = MIN_QUALITY
  end

  def expired?
    item.sell_in.negative?
  end
end
