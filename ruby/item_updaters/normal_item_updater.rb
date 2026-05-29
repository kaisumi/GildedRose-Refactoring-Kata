# frozen_string_literal: true

# Updates normal items, whose quality decreases as sell-in approaches.
# Once expired, normal items degrade twice as fast.
class NormalItemUpdater < ItemUpdater
  def update
    decrease_quality
    decrease_sell_in
    decrease_quality if expired?
  end
end
