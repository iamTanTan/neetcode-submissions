class Solution {
    func minCostClimbingStairs(_ cost: [Int]) -> Int {
        var map = [Int: Int]()
        return min(dfs(0, cost, &map), dfs(1, cost, &map))
    }

    private func dfs(_ i: Int, _ cost: [Int], _ map: inout [Int:Int]) -> Int {
        if let memoRes = map[i] { return memoRes }
        if i >= cost.count { return 0 }
        map[i] = cost[i] + min(dfs(i + 1, cost, &map), dfs(i + 2, cost, &map))
        return map[i]!
    }
}
