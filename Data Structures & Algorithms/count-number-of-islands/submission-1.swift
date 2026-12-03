class Solution {
    // space: O(n * m)
    // time: O(n * m)

    func numIslands(_ grid: [[Character]]) -> Int {
        var g = grid
        var count = 0

        for r in 0..<g.count {
            for c in 0..<g[0].count {
                if g[r][c] == "1" {
                    sinkIslands(&g, r: r, c: c)
                    count += 1
                }
            }
        }

        return count
    }

    private let dir = [[-1, 0], [1, 0], [0, 1], [0, -1]]
    private func sinkIslands(_ g: inout [[Character]], r: Int, c: Int) {
        guard r >= 0 && c >= 0 && r < g.count && c < g[0].count && g[r][c] == "1" else {
            return
        }

        g[r][c] = "0"

        for d in dir {
            let newR = r + d[0]
            let newC = c + d[1]

            sinkIslands(&g, r: newR, c: newC)
        }
    }
}
