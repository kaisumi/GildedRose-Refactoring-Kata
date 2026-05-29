# frozen_string_literal: true

require_relative 'item_updaters'
require_relative 'item_updater_factory'

# Coordinates daily quality updates for all inventory items.
# Item-specific rules are delegated to ItemUpdater implementations.
class GildedRose
  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each do |item|
      ItemUpdaterFactory.build_for(item).update
    end
  end
end

# Represents an inventory item from the original kata.
# This data object intentionally stays behavior-free.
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
