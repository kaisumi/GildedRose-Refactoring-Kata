# frozen_string_literal: true

# Builds the updater that implements the quality rules for an item.
# Unknown item names use the normal item behavior.
class ItemUpdaterFactory
  ITEM_NAME_SULFURAS = 'Sulfuras, Hand of Ragnaros'
  ITEM_NAME_AGED_BRIE = 'Aged Brie'
  ITEM_NAME_BACKSTAGE_PASSES = 'Backstage passes to a TAFKAL80ETC concert'
  ITEM_NAME_CONJURED_PREFIX = 'Conjured '

  UPDATER_BY_ITEM_NAME = {
    ITEM_NAME_SULFURAS => SulfurasUpdater,
    ITEM_NAME_AGED_BRIE => AgedBrieUpdater,
    ITEM_NAME_BACKSTAGE_PASSES => BackstagePassUpdater
  }.freeze

  def self.build_for(item)
    updater = UPDATER_BY_ITEM_NAME.fetch(item.name) do
      item.name.start_with?(ITEM_NAME_CONJURED_PREFIX) ? ConjuredItemUpdater : NormalItemUpdater
    end

    updater.new(item)
  end
end
