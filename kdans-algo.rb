arr = [-2, 1, -3, 4, -1, 2, 1, -5, 4]
# out: 6
def max_sum(arr)
  current_sum = arr[0]
  max_sum = arr[0]

  arr.each do |num|
    sum = current_sum + num
    if sum > num
      current_sum = sum
    else
      current_sum = num
    end

    # current_sum = [num, sum].max

    if current_sum > max_sum
      max_sum = current_sum 
    end

    # max_sum = [max_sum, current_sum].max
  end

  max_sum
end