class Solution {
    func orangesRotting(_ grid: [[Int]]) -> Int {
        var grid = grid
        var freshCount = 0

        var rotPos = [(Int, Int)]()
        for r in 0..<grid.count {
            for c in 0..<grid[0].count {
                if grid[r][c] == 1 {
                    freshCount += 1
                } else if grid[r][c] == 2 {
                    rotPos.append((r, c))
                }
            }
        }

        if freshCount == 0 {
            return 0
        }

        var time = 0
        let d = [[0, 1], [0, -1], [1, 0], [-1, 0]]
        var head = 0
        var q = [[(Int, Int)]]()
        q.append(rotPos)

        while head < q.count {
            let currentRot = q[head]
            rotPos = []
            head += 1

            for rot in currentRot {
                for dir in d {
                    let newR = rot.0 + dir[0]
                    let newC = rot.1 + dir[1]

                    if newR >= 0 && newR < grid.count && newC >= 0 && newC < grid[0].count 
                        && grid[newR][newC] == 1 {
                            grid[newR][newC] = 0
                            freshCount -= 1
                            rotPos.append((newR, newC))
                        } 
                }
            }

            if !rotPos.isEmpty {
                q.append(rotPos)
                time += 1
            }
        }

        return freshCount == 0 ? time : -1
    }
}
