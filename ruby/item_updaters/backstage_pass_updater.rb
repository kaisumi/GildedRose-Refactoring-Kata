# frozen_string_literal: true

class BackstagePassUpdater < ItemUpdater
  def update
    increase_quality
    increase_quality if item.sell_in < 11
    increase_quality if item.sell_in < 6
    decrease_sell_in
    item.quality = 0 if expired?
  end
end
