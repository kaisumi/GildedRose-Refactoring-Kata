# frozen_string_literal: true

# Updates Aged Brie, whose quality increases as it ages.
# Quality is still capped by the shared maximum.
class AgedBrieUpdater < ItemUpdater
  private

  def update_quality_before_sell_in
    increase_quality
  end

  def update_quality_after_sell_in
    increase_quality
  end
end
