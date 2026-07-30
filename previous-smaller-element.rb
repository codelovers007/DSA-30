# Find the nearest smaller element to the left.
# Input:
nums = [4,5,2,10,8]

# Output:
# [-1,4,-1,2,2]

def previous_smaller(nums)
  result = Array.new(nums.length, -1)
  stack = []

  (nums.length - 1).downto(0) do |index|
    while !stack.empty? && nums[stack.last] > nums[index]
      idx = stack.pop
      result[idx] = nums[index]
    end

    stack << index
  end
  result
end