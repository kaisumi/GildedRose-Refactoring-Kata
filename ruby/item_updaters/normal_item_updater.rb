# frozen_string_literal: true

class NormalItemUpdater < ItemUpdater
  def update
    decrease_quality
    decrease_sell_in
    decrease_quality if expired?
  end
end
