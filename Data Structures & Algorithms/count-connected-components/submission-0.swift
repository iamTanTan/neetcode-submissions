class Solution {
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
        self.parent = Array(0..<n)
        self.size = Array(repeating: 1, count: n)
        self.count = n
    }

    func find(_ val: Int) -> Int {
        if parent[val] != val {
            parent[val] = find(parent[val])
        }
        return parent[val]
    }

    @discardableResult
    func union(_ val1: Int, _ val2: Int) -> Bool {
        let rootX = find(val1)
        let rootY = find(val2)

        if rootX == rootY { return false }

        if size[rootX] < size[rootY] {
            parent[rootX] = rootY
            size[rootY] += size[rootX]
        } else {
            parent[rootY] = rootX
            size[rootX] += rootY
        }
        count -= 1

        return true
    }
}
