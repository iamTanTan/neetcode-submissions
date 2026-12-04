class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        // continue r = r + 1, until price[r] - price[l] <= 0
        // then shift l = r, r = r + 1
        // store max(max, price[r] - price[l])
        // return max
        guard prices.count > 1 else {
            return 0
        }

        var r = 1
        var l = 0
        var maxSell = 0

        // [3, 2, 5, 0, 15, 2]

        while r < prices.count {
            let currentSell = prices[r] - prices[l]

            if currentSell <= 0 {
                l = r
                r = l + 1
            } else {
                maxSell = max(maxSell, currentSell)
                r += 1
            }
        }

        return maxSell
    }
}
