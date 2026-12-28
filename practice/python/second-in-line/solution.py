def odd_positions(items):
  return [val for idx, val in enumerate(items) if idx % 2 != 0]
