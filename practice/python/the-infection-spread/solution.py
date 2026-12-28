def oranges_rotting(grid):
  rows, cols = len(grid), len(grid[0])
  minutes = 0
  directions = [(1, 0), (-1, 0), (0, 1), (0, -1)]

  while True:
    newly_rotten = []
    
    # 1. Scan the grid to find all fresh oranges adjacent to current rotten ones
    for i in range(rows):
      for j in range(cols):
        if grid[i][j] == 2:
          for di, dj in directions:
            ni, nj = i + di, j + dj
            if 0 <= ni < rows and 0 <= nj < cols and grid[ni][nj] == 1:
              newly_rotten.append((ni, nj))

    # 2. If no new oranges rotted this minute, stop the simulation
    if not newly_rotten:
      break

    # 3. Update the grid for the next minute and increment the timer
    for ni, nj in newly_rotten:
      grid[ni][nj] = 2
    minutes += 1

  # 4. Check if any unreachable fresh oranges remain
  for row in grid:
    if 1 in row:
      return -1

  return minutes
