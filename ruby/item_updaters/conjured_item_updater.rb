# frozen_string_literal: true

# Updates conjured items, which degrade twice as fast as normal items.
# Quality is still bounded by the shared minimum.
class ConjuredItemUpdater < ItemUpdater
  def update
    decrease_quality(2)
    decrease_sell_in
    decrease_quality(2) if expired?
  end
end
