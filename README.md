# B-Tree

A ZeroCourse project for Course 8.1: Database Systems.

## What You'll Build

Implement a B-tree data structure — the core index structure used by PostgreSQL and SQLite. Your B-tree supports insert, search, delete, range scan, and ASCII visualization. You'll handle node splitting on insert and merging/redistribution on delete.

### Methods

| Method | Description |
|--------|-------------|
| `initialize(t)` | Create empty B-tree with minimum degree t |
| `search(key)` | Find a key, return [node, index] or nil |
| `insert(key)` | Insert with preemptive splitting |
| `delete(key)` | Delete with predecessor/successor replacement |
| `traverse(&block)` | In-order traversal of all keys |
| `range_scan(low, high)` | All keys in [low, high] inclusive |
| `height` | Tree height (0 for empty) |
| `count` | Total number of keys |
| `to_a` | All keys as sorted array |
| `min` / `max` | Smallest / largest key |
| `to_s` | ASCII tree visualization |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/btree.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `search` — it's the simplest and helps you understand the tree structure.
- Then implement `insert` with preemptive splitting (split full nodes on the way down).
- `traverse` and `to_a` are straightforward once insert works.
- `delete` is the hardest — handle leaf deletion first, then internal nodes.
- A B-tree with t=2 is a "2-3-4 tree" (nodes hold 1-3 keys).
- All leaves must be at the same depth — this is a key invariant.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "insert"      # Run only specific tests
```
