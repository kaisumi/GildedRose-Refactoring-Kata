# frozen_string_literal: true

class ConjuredItemUpdater < ItemUpdater
  def update
    decrease_quality(2)
    decrease_sell_in
    decrease_quality(2) if expired?
  end
end
