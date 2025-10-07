# frozen_string_literal: true

# Hadles the space a piece can be inserted to
class GridSpace
  attr_reader :position, :color

  def initialize(position, color = nil)
    @position = position
    @color = color
  end

  def update_color(color)
    @color = color
  end
end
