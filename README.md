# Tower of Hanoi - Bash Implementation

Two implementations demonstrating recursion and iteration patterns.

## Files

- `tower_of_hanoi.sh` - Text-only recursive solution
- `tower_of_hanoi_visual.sh` - Visual ASCII representation with animated moves

## Running

```bash
./tower_of_hanoi.sh [number_of_disks]
./tower_of_hanoi_visual.sh [number_of_disks]
```

## Complexity

- Time: O(2^n) - must visit each of 2^n - 1 moves
- Space: O(n) - recursion stack depth equals disk count

