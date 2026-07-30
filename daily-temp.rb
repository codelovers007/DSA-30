
temperatures = [73,74,75,71,69,72,76,73]

# un-optimize solution
def daily_temprature(temperatures)
  result = []
  temperatures.each_with_index do |current_day_temp, current_day_index|
    # result << 0 if current_day_index == temperatures.size - 1

    found = false
    (current_day_index + 1...temperatures.size).each do |future_day_index|
      if temperatures[future_day_index] > current_day_temp
        result << future_day_index - current_day_index
        found = true
        break;
      end
    end
    result << 0 unless found
  end
  result
end