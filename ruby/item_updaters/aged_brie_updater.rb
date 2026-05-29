# frozen_string_literal: true

# Updates Aged Brie, whose quality increases as it ages.
# Quality is still capped by the shared maximum.
class AgedBrieUpdater < ItemUpdater
  def update
    increase_quality
    decrease_sell_in
    increase_quality if expired?
  end
end
