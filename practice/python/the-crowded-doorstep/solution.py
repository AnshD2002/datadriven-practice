def top_destination(shipments):
  stats = {} 
  for origin, destinations in shipments.items():
    for dest in destinations:
      if dest not in stats:
        stats[dest] = [0, set()]
      stats[dest][0] += 1
      stats[dest][1].add(origin)

  return min(
    stats,
    key=lambda d: (-stats[d][0], -len(stats[d][1]), d),
    default=None
  )
