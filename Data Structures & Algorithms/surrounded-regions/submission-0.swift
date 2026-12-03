class Solution {

    /*
        Check all edges
        If any edge is a 'O', perform BFS to mark all connected 'O' as visited (map 1D pos to true if edge)
        For all other innercells, set them to 'X' if not visited
    */

    func solve(_ board: inout [[Character]]) {
        if board.count <= 1 || board[0].count <= 1 {
            return
        }

        var visited = Array(repeating: false, count: board.count * board[0].count)

        // iterate just on the edges
        let edgeCol = [0, board[0].count - 1]
        let edgeRow = [0, board.count - 1]

        for row in 0..<board.count {
            for col in edgeCol {
                if board[row][col] == "O" {
                    bfs(&board, r: row, c: col, visited: &visited)
                }
            }
        }

        for col in 0..<board[0].count {
            for row in edgeRow {
                if board[row][col] == "O" {
                    bfs(&board, r: row, c: col, visited: &visited)
                }
            }
        }

        for r in 1..<board.count - 1 {
            for c in 1..<board[0].count - 1 {
                if !visited[convert(r: r, c: c, n: board[0].count)] {
                    board[r][c] = "X"
                }
            }
        }
    }

    private let dir = [[0, 1], [0, -1], [1, 0], [-1, 0]]
    private func bfs(_ board: inout [[Character]], r: Int, c: Int, visited: inout [Bool]) {
        guard r >= 0 && c >= 0 && r < board.count && c < board[0].count && board[r][c] == "O" && !visited[convert(r: r, c: c, n: board[0].count)] else {
            return
        }

        //visit
        visited[convert(r: r, c: c, n: board[0].count)] = true

        for d in dir {
            bfs(&board, r: r + d[0], c: c + d[1], visited: &visited)
        }
    }

    private func convert(r: Int, c: Int, n: Int) -> Int {
        return r * n + c
    }
}
