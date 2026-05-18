# frozen_string_literal: true

class GildedRose
  ITEM_NAME_SULFURAS = 'Sulfuras, Hand of Ragnaros'
  ITEM_NAME_AGED_BRIE = 'Aged Brie'
  ITEM_NAME_BACKSTAGE_PASSES = 'Backstage passes to a TAFKAL80ETC concert'
  ITEM_NAME_CONJURED_MANA_CAKE = 'Conjured Mana Cake'
  ITEM_NAMES = [ITEM_NAME_SULFURAS, ITEM_NAME_AGED_BRIE, ITEM_NAME_BACKSTAGE_PASSES,
                ITEM_NAME_CONJURED_MANA_CAKE].freeze

  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each do |item|
      case item.name
      when ITEM_NAME_SULFURAS
        update_quality_for_sulfuras(item)
      when ITEM_NAME_AGED_BRIE
        update_quality_for_aged_brie(item)
      when ITEM_NAME_BACKSTAGE_PASSES
        update_quality_for_backstage_passes(item)
      when ITEM_NAME_CONJURED_MANA_CAKE
        update_quality_for_conjured_mana_cake(item)
      else
        update_quality_for_other_items(item)
      end
    end
  end

  private

  def update_quality_for_sulfuras(item)
    return unless item.name == ITEM_NAME_SULFURAS

    nil
  end

  def update_quality_for_aged_brie(item)
    return unless item.name == ITEM_NAME_AGED_BRIE

    item.quality = item.quality + 1 if item.quality < 50

    item.sell_in = item.sell_in - 1

    return unless item.sell_in.negative?
    return unless item.quality < 50

    item.quality = item.quality + 1
  end

  def update_quality_for_backstage_passes(item)
    return unless item.name == ITEM_NAME_BACKSTAGE_PASSES

    if item.quality < 50
      item.quality = item.quality + 1
      item.quality = item.quality + 1 if (item.sell_in < 11) && (item.quality < 50)
      item.quality = item.quality + 1 if (item.sell_in < 6) && (item.quality < 50)
    end
    item.sell_in = item.sell_in - 1
    return unless item.sell_in.negative?

    item.quality = item.quality - item.quality
  end

  def update_quality_for_other_items(item)
    return if ITEM_NAMES.include? item.name

    item.quality = item.quality - 1 if item.quality.positive?
    item.sell_in = item.sell_in - 1
    return unless item.sell_in.negative?

    item.quality = item.quality - 1 if item.quality.positive?
  end

  def update_quality_for_conjured_mana_cake(item)
    return unless item.name == ITEM_NAME_CONJURED_MANA_CAKE

    item.quality = item.quality - 2 if item.quality.positive?
    item.sell_in = item.sell_in - 1
    return unless item.sell_in.negative?

    item.quality = item.quality - 2 if item.quality.positive?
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
