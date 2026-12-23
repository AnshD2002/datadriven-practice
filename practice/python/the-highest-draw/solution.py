def largest_arrangement(card):
  if len(card)<=1:
    return 0
  else :
    ans = ""
    card = list(card)
    card.sort(reverse = True)
    for i in card:
      ans = ans + str(i)

  return int(ans)
