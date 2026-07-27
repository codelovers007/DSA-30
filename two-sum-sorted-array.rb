# https://leetcode.com/problems/two-sum/description/
# Sorted Array

nums = [2,7,11,15]
target = 9
output: [0, 1]

# nums = [2,7,11,15]
# target = 26
# output:  [2, 3]
def two_sum(nums, target)
  left = 0
  right = nums.length - 1

  while left < right
    sum = nums[left] + nums[right]
    if sum == target
      return [left, right]
    elsif sum > target
      right -= 1
    elsif sum < target
      left += 1
    end
  end
end

