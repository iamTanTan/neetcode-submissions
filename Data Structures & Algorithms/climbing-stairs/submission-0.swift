class Solution {
    func climbStairs(_ n: Int) -> Int {
        var memo = [Int:Int]()
        return climbStairs(n, &memo)
    }

    private func climbStairs(_ n: Int, _ memo: inout [Int: Int]) -> Int {   
        if let storedRes = memo[n] { return storedRes }
        if n <= 2 { return n }
        memo[n] = climbStairs(n - 2, &memo) + climbStairs(n - 1, &memo)
        return memo[n] ?? 0
    }
}
