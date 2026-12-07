class Solution {
    func uniquePaths(_ m: Int, _ n: Int) -> Int {
        var memo = [String: Int]()
        return uniquePaths(0, 0, m, n, &memo)
    }

    private func uniquePaths(
        _ r: Int, 
        _ c: Int, 
        _ m: Int, 
        _ n: Int, 
        _ memo: inout [String: Int]
    ) -> Int {
        if let res = memo["\(r),\(c)"] { return res }
        if (r == m - 1 && c == n - 1) { return 1 }
        if (r >= m || c >= n) { return 0 }
      
        memo["\(r),\(c)"] = uniquePaths(r + 1, c, m, n, &memo) + uniquePaths(r, c + 1, m, n, &memo)
        return memo["\(r),\(c)"]!
    }
}
