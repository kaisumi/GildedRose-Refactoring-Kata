# frozen_string_literal: true

# Updates backstage passes, which gain value faster near the concert.
# After the concert date passes, their quality drops to zero.
class BackstagePassUpdater < ItemUpdater
  def update
    increase_quality
    increase_quality if item.sell_in < 11
    increase_quality if item.sell_in < 6
    decrease_sell_in
    item.quality = 0 if expired?
  end
end
