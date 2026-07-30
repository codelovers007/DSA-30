# https://leetcode.com/problems/product-of-array-except-self/description/

# def product_except_self(nums)
#   result = []

#   (0...nums.length).each do |i|
#     product = 1
#     (0...nums.length).each do |j|
#       next if i == j
#       product = product * nums[j]
#     end

#     result << product
#   end
#   result
# end


nums = [1,2,3,4] 
# Optimal solution
# def product_except_self(nums)
#   product = 1
#   prefix_result = []

#   (0...nums.length).each do |index|
#     prefix_result << if index == 0
#        product
#     else
#       product = product * nums[index - 1]
#       product
#     end
#   end

#   product = 1
#   sufix_result = []
#   (nums.length-1).downto(0).each do |index|
#     sufix_result[index] = if index == nums.length - 1
#        product
#     else
#       product = product * nums[index + 1]
#       product
#     end
#   end

#   prefix_result.each_with_index do |num, index|
#     prefix_result[index] = sufix_result[index] * num
#   end

#   prefix_result
# end

# Refactored Solution
def product_except_self(nums)
  prefix = 1
  suffix = 1
  result = []

  (0...nums.size).each do |index|
    result[index] = prefix
    prefix *= nums[index]
  end

  (nums.size-1).downto(0).each do |index|
    result[index] = result[index] * suffix
    suffix *= nums[index]
  end

  result
end