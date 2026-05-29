# frozen_string_literal: true

# Updates Sulfuras, a legendary item that never changes.
# Its sell-in and quality are intentionally left untouched.
class SulfurasUpdater < ItemUpdater
  private

  def next_quality
    item.quality
  end

  def next_sell_in
    item.sell_in
  end
end
