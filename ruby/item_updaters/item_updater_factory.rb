# frozen_string_literal: true

# Selects the updater that implements the quality rules for an item.
# Unknown item names use the normal item behavior.
class ItemUpdaterFactory
  ITEM_NAME_SULFURAS = 'Sulfuras, Hand of Ragnaros'
  ITEM_NAME_AGED_BRIE = 'Aged Brie'
  ITEM_NAME_BACKSTAGE_PASSES = 'Backstage passes to a TAFKAL80ETC concert'
  ITEM_NAME_CONJURED_MANA_CAKE = 'Conjured Mana Cake'

  def self.for(item)
    case item.name
    when ITEM_NAME_SULFURAS
      SulfurasUpdater.new(item)
    when ITEM_NAME_AGED_BRIE
      AgedBrieUpdater.new(item)
    when ITEM_NAME_BACKSTAGE_PASSES
      BackstagePassUpdater.new(item)
    when ITEM_NAME_CONJURED_MANA_CAKE
      ConjuredItemUpdater.new(item)
    else
      NormalItemUpdater.new(item)
    end
  end
end
