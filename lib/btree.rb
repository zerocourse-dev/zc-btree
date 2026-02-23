# frozen_string_literal: true

# B-Tree Implementation
#
# Implement a B-tree of order T (minimum degree). Each node holds between T-1 and 2T-1 keys
# (except the root, which can hold as few as 1). Each internal node has one more child than keys.
#
# Implement in order:
#   1. search — find a key in the tree
#   2. insert — add a key, splitting nodes as needed
#   3. traverse — in-order traversal of all keys
#   4. delete — remove a key, merging/redistributing as needed
#   5. range_scan — find all keys in a range
#   6. height — compute tree height
#   7. count — count all keys
#   8. to_a — all keys as sorted array
#   9. min / max — find smallest / largest key
#  10. to_s — ASCII visualization of tree structure

class BTree
  # A B-tree node. Provided for you — do not modify.
  class Node
    attr_accessor :keys, :children, :leaf

    def initialize(leaf: true)
      @keys = []
      @children = []
      @leaf = leaf
    end
  end

  attr_reader :root, :t

  # Initialize a B-tree with minimum degree t.
  # t=2 means each node holds 1-3 keys (a 2-3-4 tree).
  #
  # @param t [Integer] minimum degree (must be >= 2)
  # @return [BTree]
  #
  # Example:
  #   tree = BTree.new(2)  # order-2 B-tree (2-3-4 tree)
  def initialize(t = 2)
    raise NotImplementedError, "Implement initialize"
  end

  # Search for a key in the tree.
  # Returns [node, index] if found, nil if not found.
  #
  # @param key [Comparable] the key to search for
  # @param node [Node, nil] starting node (defaults to root)
  # @return [Array(Node, Integer), nil]
  #
  # Example:
  #   tree.insert(10); tree.insert(20)
  #   tree.search(10)  #=> [node, 0]
  #   tree.search(15)  #=> nil
  def search(key, node = nil)
    raise NotImplementedError, "Implement search"
  end

  # Insert a key into the tree. Splits nodes proactively on the way down
  # (preemptive splitting) so we never need to split going back up.
  # Duplicate keys are ignored (not inserted).
  #
  # @param key [Comparable] the key to insert
  # @return [self]
  #
  # Example:
  #   tree.insert(10).insert(20).insert(5)
  #   tree.to_a  #=> [5, 10, 20]
  def insert(key)
    raise NotImplementedError, "Implement insert"
  end

  # Delete a key from the tree. Handles three cases:
  # 1. Key in leaf: remove directly (ensure node has enough keys first)
  # 2. Key in internal node: replace with predecessor/successor, then delete that
  # 3. Key not in node: descend to appropriate child (ensure child has >= t keys)
  #
  # @param key [Comparable] the key to delete
  # @return [self]
  #
  # Example:
  #   tree.insert(10).insert(20).insert(5)
  #   tree.delete(10)
  #   tree.to_a  #=> [5, 20]
  def delete(key)
    raise NotImplementedError, "Implement delete"
  end

  # In-order traversal: yields each key to the block.
  # If no block given, returns an Enumerator.
  #
  # @param node [Node, nil] starting node (defaults to root)
  # @yield [key] each key in sorted order
  # @return [Enumerator, self]
  #
  # Example:
  #   tree.traverse { |k| print "#{k} " }  #=> "5 10 20 "
  def traverse(node = nil, &block)
    raise NotImplementedError, "Implement traverse"
  end

  # Find all keys in the range [low, high] (inclusive).
  #
  # @param low [Comparable] lower bound
  # @param high [Comparable] upper bound
  # @return [Array<Comparable>]
  #
  # Example:
  #   tree.range_scan(5, 15)  #=> [5, 10]
  def range_scan(low, high)
    raise NotImplementedError, "Implement range_scan"
  end

  # Return the height of the tree (root is height 1, empty tree is 0).
  #
  # @return [Integer]
  def height
    raise NotImplementedError, "Implement height"
  end

  # Count the total number of keys in the tree.
  #
  # @return [Integer]
  def count
    raise NotImplementedError, "Implement count"
  end

  # Return all keys as a sorted array.
  #
  # @return [Array<Comparable>]
  def to_a
    raise NotImplementedError, "Implement to_a"
  end

  # Return the minimum key in the tree, or nil if empty.
  #
  # @return [Comparable, nil]
  def min
    raise NotImplementedError, "Implement min"
  end

  # Return the maximum key in the tree, or nil if empty.
  #
  # @return [Comparable, nil]
  def max
    raise NotImplementedError, "Implement max"
  end

  # Return an ASCII visualization of the tree structure.
  # Each level is indented. Keys within a node are shown as [k1|k2|k3].
  #
  # @return [String]
  #
  # Example:
  #   "[10]"
  #   "  [5]"
  #   "  [20|30]"
  def to_s
    raise NotImplementedError, "Implement to_s"
  end
end
