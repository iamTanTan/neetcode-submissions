class Solution {
    func searchMatrix(_ matrix: [[Int]], _ target: Int) -> Bool {
        // perform a binary search
        let ROWS = matrix.count
        let COLS = matrix[0].count

        var l = 0
        var r = ROWS * COLS - 1

        while l <= r {
            let m = l + (r - l) / 2
            let row = m / COLS
            let col = m % COLS

            if target == matrix[row][col] {
                return true
            } else if target > matrix[row][col] {
                l = m + 1
            } else {
                r = m - 1
            }
        }

        return false
    }
}
