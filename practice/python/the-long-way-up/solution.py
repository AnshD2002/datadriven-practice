def sort_ascending(nums):
  x = 0
  # print(len(nums))
  for i in range(len(nums)):
    for j in range(i,len(nums)):
      # print(nums)
      if nums[i]>=nums[j]:
        x = nums[i]
        nums[i] = nums[j]
        nums[j] = x

  return nums
