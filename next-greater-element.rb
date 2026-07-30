nums = [2, 1, 3, 2, 4, 3]
# output [3,3,4,4,-1,-1]
#LIFO

# nums = [1, 2, 3, 2, 4, 3]

# nums = [2, 4, 0, 9, 6, 11]

def next_greater_elements(nums)
  stack = []
  result = Array.new(nums.size, -1)

  nums.each_with_index do |num, index|
     while !stack.empty? && nums[stack.last] < num do
       idx = stack.pop
       result[idx] = num
     end

     stack << index
  end
  result
end
