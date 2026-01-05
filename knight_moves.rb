def knight_moves(start, finish)
  # All possible knight moves (L-shape: 2 in one direction, 1 perpendicular)
  moves = [
    [2, 1], [2, -1], [-2, 1], [-2, -1],
    [1, 2], [1, -2], [-1, 2], [-1, -2]
  ]

  # Check if position is valid on 8x8 board
  def valid_position?(pos)
    pos[0].between?(0, 7) && pos[1].between?(0, 7)
  end

  # BFS to find shortest path
  queue = [[start, [start]]]  # [current_position, path_to_reach_it]
  visited = [start]

  until queue.empty?
    current_pos, path = queue.shift

    # Found the destination
    return path if current_pos == finish

    # Explore all possible knight moves from current position
    moves.each do |move|
      next_pos = [current_pos[0] + move[0], current_pos[1] + move[1]]

      # Only explore valid, unvisited positions
      if valid_position?(next_pos) && !visited.include?(next_pos)
        visited << next_pos
        queue << [next_pos, path + [next_pos]]
      end
    end
  end

  nil  # Should never reach here if both positions are valid
end

# Pretty print the results
def print_knight_moves(start, finish)
  path = knight_moves(start, finish)

  puts "knight_moves(#{start}, #{finish})"
  puts "=> You made it in #{path.length - 1} moves! Here's your path:"
  path.each { |pos| puts pos.inspect }
  puts
end

# Test cases
print_knight_moves([0, 0], [1, 2])
print_knight_moves([0, 0], [3, 3])
print_knight_moves([3, 3], [0, 0])
print_knight_moves([3, 3], [4, 3])
print_knight_moves([0, 0], [7, 7])
