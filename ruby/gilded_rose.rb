# frozen_string_literal: true

class GildedRose
  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each do |item|
      case item.name
      when 'Sulfuras, Hand of Ragnaros'
        update_quality_for_sulfuras(item)
      when 'Aged Brie'
        update_quality_for_aged_brie(item)
      when 'Backstage passes to a TAFKAL80ETC concert'
        update_quality_for_backstage_passes(item)
      when 'Conjured Mana Cake'
        update_quality_for_conjured_mana_cake(item)
      else
        update_quality_for_other_items(item)
      end
    end
  end

  private

  def update_quality_for_sulfuras(item)
    return unless item.name == 'Sulfuras, Hand of Ragnaros'

    nil
  end

  def update_quality_for_aged_brie(item)
    return unless item.name == 'Aged Brie'

    if item.quality < 50
      item.quality = item.quality + 1
    end

    item.sell_in = item.sell_in - 1

    if item.sell_in.negative?
      if item.quality < 50
        item.quality = item.quality + 1
      end
    end
  end

  def update_quality_for_backstage_passes(item)
    return unless item.name == 'Backstage passes to a TAFKAL80ETC concert'

    if item.quality < 50
      item.quality = item.quality + 1
      item.quality = item.quality + 1 if (item.sell_in < 11) && (item.quality < 50)
      item.quality = item.quality + 1 if (item.sell_in < 6) && (item.quality < 50)
    end
    item.sell_in = item.sell_in - 1
    if item.sell_in.negative?
      item.quality = item.quality - item.quality
    end
  end

  def update_quality_for_other_items(item)
    return if ['Sulfuras, Hand of Ragnaros', 'Aged Brie', 'Backstage passes to a TAFKAL80ETC concert'].include? item.name

    item.quality = item.quality - 1 if item.quality.positive?
    item.sell_in = item.sell_in - 1
    if item.sell_in.negative?
      item.quality = item.quality - 1 if item.quality.positive?
    end
  end
  def update_quality_for_conjured_mana_cake(item)
    return unless item.name == 'Conjured Mana Cake'

    item.quality = item.quality - 2 if item.quality.positive?
    item.sell_in = item.sell_in - 1
    if item.sell_in.negative?
      item.quality = item.quality - 2 if item.quality.positive?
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
