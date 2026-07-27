# Two sum for unsorted array, it will also work for sorted array
# https://leetcode.com/problems/two-sum/description/

nums = [3,2,4]
target = 6
# Output: [1,2]

# nums = [3,3]
# target = 6

# nums = [2,7,11,15]
# target = 9

def two_sum(nums, target)
  hash = {}

  nums.each_with_index do |num, index|
    complement = target - num
    return [hash[complement], index] if hash.key?(complement)
    hash[num] = index
  end
end



