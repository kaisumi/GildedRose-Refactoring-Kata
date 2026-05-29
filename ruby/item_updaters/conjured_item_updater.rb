# frozen_string_literal: true

# Updates conjured items, which degrade twice as fast as normal items.
# Quality is still bounded by the shared minimum.
class ConjuredItemUpdater < ItemUpdater
  private

  def degrade_rate
    2
  end
end
