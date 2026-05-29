# frozen_string_literal: true

# Updates conjured items, which degrade twice as fast as normal items.
# Quality is still bounded by the shared minimum.
class ConjuredItemUpdater < ItemUpdater
  private

  def quality_change
    sell_by_date_passed? ? -4 : -2
  end
end
