# frozen_string_literal: true

require_relative 'item_updaters'

class GildedRose
  ITEM_NAME_SULFURAS = 'Sulfuras, Hand of Ragnaros'
  ITEM_NAME_AGED_BRIE = 'Aged Brie'
  ITEM_NAME_BACKSTAGE_PASSES = 'Backstage passes to a TAFKAL80ETC concert'
  ITEM_NAME_CONJURED_MANA_CAKE = 'Conjured Mana Cake'

  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each do |item|
      item_updater_for(item).update
    end
  end

  private

  def item_updater_for(item)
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

class Item
  attr_accessor :name, :sell_in, :quality

  def initialize(name, sell_in, quality)
    @name = name
    @sell_in = sell_in
    @quality = quality
  end

  def to_s
    "#{@name}, #{@sell_in}, #{@quality}"
  end
end
