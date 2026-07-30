# Given an array of integers, find the next smaller element for every element. If there is no smaller element to its right, return -1.

nums = [4, 8, 5, 2, 25]
# Output:
# [2, 5, 2, -1, -1]


def next_smaller(nums)
  stack = []
  result = Array.new(nums.length, -1)
  nums.each_with_index do |num, index|
    while !stack.empty? &&  nums[stack.last] > num
      idx = stack.pop
      result[idx] = num
    end

    stack << index
  end
  result
end