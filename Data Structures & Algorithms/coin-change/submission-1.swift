class Solution {
    func coinChange(_ coins: [Int], _ amount: Int) -> Int {
        var memo = [Int: Int]()

        func helper(_ amount: Int) -> Int {
            if let memoRes = memo[amount] { return memoRes }
            if amount == 0 { return 0 }
            if amount < 0 { return -1 }

            var totalSteps = Int.max

            for coin in coins {
                let remainder = amount - coin
                let change = helper(remainder)
                if change != -1 {
                    totalSteps = min(totalSteps, 1 + change)
                }
            }

            memo[amount] = totalSteps == Int.max ? -1 : totalSteps
            return memo[amount]!
        }

        return helper(amount)
    }
}
