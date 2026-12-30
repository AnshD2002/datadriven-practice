def longest_span(adjustments, target):
  running_sum = 0
  longest = 0
  seen_totals = {0: -1}

  for i, v in enumerate(adjustments):
    running_sum = running_sum + v
    # print(f"{i=} --- {v=} --- {running_sum=}")

    needed = running_sum - target
    if needed in seen_totals:
      length = i - seen_totals[needed]
      # print(f"Match found! From index {seen_totals[needed] + 1} to {i} -> length = {length}")
      
      if length > longest:
        longest = length

    if running_sum not in seen_totals:
      seen_totals[running_sum] = i

  return longest
