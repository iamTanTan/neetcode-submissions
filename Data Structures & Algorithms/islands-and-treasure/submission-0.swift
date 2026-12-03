class Solution {
    func islandsAndTreasure(_ grid: inout [[Int]]) {
        // find all treasure, perform a expansion to surround non-inf tiles. Ignore inf

        var pos = [(Int, Int)]()
        let maxI = 2147483647

        for r in 0..<grid.count {
            for c in 0..<grid[0].count {
                if grid[r][c] == 0 {
                    pos.append((r, c))
                }
            }
        }

        var q = [pos]
        var value = 0
        let dir = [[1, 0], [-1, 0], [0, 1], [0, -1]]

        while value < q.count {
            let currentPos = q[value]
            value += 1
            pos = []
    
            for position in currentPos {
                for d in dir {
                    let newR = position.0 + d[0]
                    let newC = position.1 + d[1]
                    if newR >= 0 && 
                        newC >= 0 &&
                        newR < grid.count &&
                        newC < grid[0].count && 
                        grid[newR][newC] != -1 &&
                        grid[newR][newC] == maxI  {
                            grid[newR][newC] = value
                            pos.append((newR, newC))
                    }
                }
            }

            if !pos.isEmpty {
                q.append(pos)
            }
        }
    }
}
