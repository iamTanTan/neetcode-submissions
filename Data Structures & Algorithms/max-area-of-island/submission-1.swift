class Solution {
    func maxAreaOfIsland(_ grid: [[Int]]) -> Int {
        var maxArea = 0
        var grid = grid

        for r in 0..<grid.count {
            for c in 0..<grid[0].count {
                if grid[r][c] == 1 {
                    maxArea = max(maxArea, countArea(&grid, r, c))
                }
            }
        }

        return maxArea
    }

    private let dir = [[0, 1], [0, -1], [1, 0], [-1, 0]]
    private func countArea(_ grid: inout [[Int]], _ r: Int, _ c : Int) -> Int {
        guard r >= 0 && c >= 0 && r < grid.count && c < grid[0].count && grid[r][c] == 1 else {
            return 0
        }

        grid[r][c] = 0

        var area = 1
        for d in dir {
            area = area + countArea(&grid, r + d[0], c + d[1])
        }

        return area
    }
}
