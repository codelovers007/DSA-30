# https://leetcode.com/problems/contains-duplicate/description/

nums = [1,2,3,1]
# Output: true

def contains_duplicate(nums)
  hash = {}

  nums.each do |num|
    return true if hash[num]
    hash[num] = 1
  end
  false
end