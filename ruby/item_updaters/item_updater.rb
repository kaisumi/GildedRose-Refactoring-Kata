# frozen_string_literal: true

class ItemUpdater
  MAX_QUALITY = 50

  def initialize(item)
    @item = item
  end

  def update
    raise NotImplementedError
  end

  private

  attr_reader :item

  def increase_quality
    item.quality = item.quality + 1 if item.quality < MAX_QUALITY
  end

  def decrease_quality(amount = 1)
    item.quality = item.quality - amount if item.quality.positive?
  end

  def decrease_sell_in
    item.sell_in = item.sell_in - 1
  end

  def expired?
    item.sell_in.negative?
  end
end
