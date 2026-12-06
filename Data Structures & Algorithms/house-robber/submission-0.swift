class Solution {
    func rob(_ nums: [Int]) -> Int {
        if nums.count == 1 {
            return nums[0]
        }
        var memo = [Int: Int]()
        return max(rob(0, nums, &memo), rob(1, nums, &memo))
    }

    func rob(_ i: Int, _ nums: [Int], _ memo: inout [Int: Int]) -> Int {
        if let memoRes = memo[i] { return memoRes }
        if i >= nums.count { return 0 }
        memo[i] = nums[i] + max(rob(i+2, nums, &memo), rob(i+3, nums, &memo))
        return memo[i]!
    }
}
