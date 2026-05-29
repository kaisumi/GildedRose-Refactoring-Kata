# frozen_string_literal: true

require 'minitest/autorun'
require_relative 'gilded_rose'

class TestGildedRose < Minitest::Test
  def test_normal_item_name_is_not_changed
    items = [Item.new('foo', 0, 0)]
    GildedRose.new(items).update_quality

    assert_equal 'foo', items[0].name
    assert_equal(-1, items[0].sell_in)
    assert_equal 0, items[0].quality
  end
end
