# https://leetcode.com/problems/best-time-to-buy-and-sell-stock/
prices = [7,1,5,3,6,4]

def max_profit(prices)
  buy_min_price = prices[0]
  max_profit = 0

  prices.each do | sell_price |
    profit = sell_price - buy_min_price
    max_profit = [max_profit, profit].max
    buy_min_price = [sell_price, buy_min_price].min
  end
  max_profit
end


# def max_profit(prices)
#   max_profit = 0
#   (0...prices.length).each do |buy_ind|
#     (buy + 1...prices.length).each do |sell_ind|
#       profit = prices[buy_ind] - prices[sell_ind]
#       max_profit = [max_profit, profit].max
#     end
#   end
#   max_profit
# end