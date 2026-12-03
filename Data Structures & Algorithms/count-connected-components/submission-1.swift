class Solution {
    // n = 5, edges = [[0,1],[1,2],[3,4]]

    func countComponents(_ n: Int, _ edges: [[Int]]) -> Int {
        let uf = UnionFind(n)

        for edge in edges {
            uf.union(edge[0], edge[1])
        }

        return uf.count
    }
}

class UnionFind {
    private var parent: [Int] 
    private var size: [Int]
    var count: Int

    init(_ n: Int) {
        self.count = n
        self.parent = Array(0..<n) // 0, 0, 0, 3, 4
        self.size = Array(repeating: 1, count: n) // 3, 1, 1, 1, 1
    }

    // find the parent
    func find(_ val: Int) -> Int {
        if parent[val] != val {
            parent[val] = find(parent[val])
        }
        return parent[val]
    }

    // find mismatch and union if not already connected
    @discardableResult
    func union(_ val1: Int, _ val2: Int) -> Bool {
        // find mismatch of parents
        var p1 = find(val1)
        var p2 = find(val2)

        // check if already part of same connected component
        if p1 == p2 { 
            // no need to union
            return false 
        }

        if size[p1] < size[p2] {
            parent[p1] = p2
            size[p2] += size[p1]
        } else {
            parent[p2] = p1
            size[p1] += size[p2]
        }

        // decrease the count of components
        count -= 1
        return true
    }
}
