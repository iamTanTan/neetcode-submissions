class Solution {
    func rob(_ nums: [Int]) -> Int {
        if nums.count == 1 {
            return nums[0]
        }

        func helper(_ i: Int, _ endIndex: Int) -> Int {
            var memo = Array<Int?>(repeating: nil, count: nums.count)
            
            func rob(_ i: Int) -> Int {
                if i > endIndex { return 0 }
                if memo[i] != nil { return memo[i]! }
                memo[i] = max(nums[i] + rob(i + 2), rob(i + 1))
                return memo[i]!
            }
            return rob(i)
        }

        // pass in the end index
        return max(helper(0, nums.count - 2), helper(1, nums.count - 1))
    }
}
