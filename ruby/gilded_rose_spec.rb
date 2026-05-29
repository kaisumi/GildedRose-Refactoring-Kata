# frozen_string_literal: true

require 'rspec'

require File.join(File.dirname(__FILE__), 'gilded_rose')

describe GildedRose do
  let(:items) do
    [
      Item.new('+5 Dexterity Vest', 10, 20),
      Item.new('Aged Brie', 2, 0),
      Item.new('Elixir of the Mongoose', 5, 7),
      Item.new('Sulfuras, Hand of Ragnaros', 0, 80),
      Item.new('Sulfuras, Hand of Ragnaros', -1, 80),
      Item.new('Backstage passes to a TAFKAL80ETC concert', 15, 20),
      Item.new('Backstage passes to a TAFKAL80ETC concert', 10, 49),
      Item.new('Backstage passes to a TAFKAL80ETC concert', 5, 49),
      # This Conjured item does not work properly yet
      Item.new('Conjured Mana Cake', 3, 6)
    ]
  end
  let(:gilded_rose) { described_class.new(items) }

  it 'shows the same behavior as texttest_fixture on day 1' do
    gilded_rose.update_quality
    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 9, 19',
      'Aged Brie, 1, 1',
      'Elixir of the Mongoose, 4, 6',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 14, 21',
      'Backstage passes to a TAFKAL80ETC concert, 9, 50',
      'Backstage passes to a TAFKAL80ETC concert, 4, 50',
      'Conjured Mana Cake, 2, 4'
    ]
  end

  it 'shows the same behavior as texttest_fixture on day 2' do
    2.times { gilded_rose.update_quality }
    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 8, 18',
      'Aged Brie, 0, 2',
      'Elixir of the Mongoose, 3, 5',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 13, 22',
      'Backstage passes to a TAFKAL80ETC concert, 8, 50',
      'Backstage passes to a TAFKAL80ETC concert, 3, 50',
      'Conjured Mana Cake, 1, 2'
    ]
  end

  it 'shows the same behavior as texttest_fixture on day 3' do
    3.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 7, 17',
      'Aged Brie, -1, 4',
      'Elixir of the Mongoose, 2, 4',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 12, 23',
      'Backstage passes to a TAFKAL80ETC concert, 7, 50',
      'Backstage passes to a TAFKAL80ETC concert, 2, 50',
      'Conjured Mana Cake, 0, 0'
    ]
  end

  it 'shows the same behavior as texttest_fixture on day 4' do
    4.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 6, 16',
      'Aged Brie, -2, 6',
      'Elixir of the Mongoose, 1, 3',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 11, 24',
      'Backstage passes to a TAFKAL80ETC concert, 6, 50',
      'Backstage passes to a TAFKAL80ETC concert, 1, 50',
      'Conjured Mana Cake, -1, 0'
    ]
  end

  it 'shows the same behavior as texttest_fixture on day 5' do
    5.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 5, 15',
      'Aged Brie, -3, 8',
      'Elixir of the Mongoose, 0, 2',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 10, 25',
      'Backstage passes to a TAFKAL80ETC concert, 5, 50',
      'Backstage passes to a TAFKAL80ETC concert, 0, 50',
      'Conjured Mana Cake, -2, 0'
    ]
  end
  it 'shows the same behavior as texttest_fixture on day 6' do
    6.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 4, 14',
      'Aged Brie, -4, 10',
      'Elixir of the Mongoose, -1, 0',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 9, 27',
      'Backstage passes to a TAFKAL80ETC concert, 4, 50',
      'Backstage passes to a TAFKAL80ETC concert, -1, 0',
      'Conjured Mana Cake, -3, 0'
    ]
  end
  it 'shows the same behavior as texttest_fixture on day 7' do
    7.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 3, 13',
      'Aged Brie, -5, 12',
      'Elixir of the Mongoose, -2, 0',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 8, 29',
      'Backstage passes to a TAFKAL80ETC concert, 3, 50',
      'Backstage passes to a TAFKAL80ETC concert, -2, 0',
      'Conjured Mana Cake, -4, 0'
    ]
  end
  it 'shows the same behavior as texttest_fixture on day 8' do
    8.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 2, 12',
      'Aged Brie, -6, 14',
      'Elixir of the Mongoose, -3, 0',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 7, 31',
      'Backstage passes to a TAFKAL80ETC concert, 2, 50',
      'Backstage passes to a TAFKAL80ETC concert, -3, 0',
      'Conjured Mana Cake, -5, 0'
    ]
  end
  it 'shows the same behavior as texttest_fixture on day 9' do
    9.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 1, 11',
      'Aged Brie, -7, 16',
      'Elixir of the Mongoose, -4, 0',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 6, 33',
      'Backstage passes to a TAFKAL80ETC concert, 1, 50',
      'Backstage passes to a TAFKAL80ETC concert, -4, 0',
      'Conjured Mana Cake, -6, 0'
    ]
  end
  it 'shows the same behavior as texttest_fixture on day 10' do
    10.times { gilded_rose.update_quality }

    expect(items.map(&:to_s)).to eq [
      '+5 Dexterity Vest, 0, 10',
      'Aged Brie, -8, 18',
      'Elixir of the Mongoose, -5, 0',
      'Sulfuras, Hand of Ragnaros, 0, 80',
      'Sulfuras, Hand of Ragnaros, -1, 80',
      'Backstage passes to a TAFKAL80ETC concert, 5, 35',
      'Backstage passes to a TAFKAL80ETC concert, 0, 50',
      'Backstage passes to a TAFKAL80ETC concert, -5, 0',
      'Conjured Mana Cake, -7, 0'
    ]
  end

  it 'does not reduce conjured item quality below zero' do
    items = [Item.new('Conjured Mana Cake', 3, 1)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Conjured Mana Cake, 2, 0'
  end

  it 'degrades normal item quality twice as fast after the sell by date' do
    items = [Item.new('foo', 0, 10)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'foo, -1, 8'
  end

  it 'increases aged brie quality twice as fast after the sell by date' do
    items = [Item.new('Aged Brie', 0, 10)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Aged Brie, -1, 12'
  end

  it 'drops backstage pass quality to zero after the sell by date' do
    items = [Item.new('Backstage passes to a TAFKAL80ETC concert', 0, 10)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Backstage passes to a TAFKAL80ETC concert, -1, 0'
  end

  it 'does not update sulfuras sell in or quality' do
    items = [Item.new('Sulfuras, Hand of Ragnaros', 0, 80)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Sulfuras, Hand of Ragnaros, 0, 80'
  end

  it 'degrades conjured item quality twice as fast as normal items after the sell by date' do
    items = [Item.new('Conjured Mana Cake', 0, 10)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Conjured Mana Cake, -1, 6'
  end

  it 'degrades every conjured item quality twice as fast as normal items' do
    items = [Item.new('Conjured Sword', 3, 6)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Conjured Sword, 2, 4'
  end

  it 'degrades every conjured item quality twice as fast after the sell by date' do
    items = [Item.new('Conjured Sword', 0, 10)]
    described_class.new(items).update_quality

    expect(items.first.to_s).to eq 'Conjured Sword, -1, 6'
  end
end
