# frozen_string_literal: true

class AgedBrieUpdater < ItemUpdater
  def update
    increase_quality
    decrease_sell_in
    increase_quality if expired?
  end
end
