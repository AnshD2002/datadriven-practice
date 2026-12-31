def is_rotation(pattern, other):
  if len(pattern) != len(other):
    return False
  else:
    for i in range(len(pattern)+1):
      if pattern == other:
        return True
      pattern = pattern[1:] + pattern[:1]
  return False
