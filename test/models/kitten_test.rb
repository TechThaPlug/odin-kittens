require "test_helper"

class KittenTest < ActiveSupport::TestCase
  test "should require a name" do
    kitten = Kitten.new(age: 1, cuteness: 5, softness: 5)

    assert_not kitten.valid?
    assert_includes kitten.errors[:name], "can't be blank"
  end

  test "should reject negative age" do
    kitten = Kitten.new(name: "Milo", age: -1, cuteness: 5, softness: 5)

    assert_not kitten.valid?
  end

  test "should reject negative cuteness" do
    kitten = Kitten.new(name: "Milo", age: 1, cuteness: -1, softness: 5)

    assert_not kitten.valid?
  end

  test "should reject negative softness" do
    kitten = Kitten.new(name: "Milo", age: 1, cuteness: 5, softness: -1)

    assert_not kitten.valid?
  end
end
