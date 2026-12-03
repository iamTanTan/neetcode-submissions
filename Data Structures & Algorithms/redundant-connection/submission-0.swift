class Solution {
    func findRedundantConnection(_ edges: [[Int]]) -> [Int] {
        let uf = UnionFind(edges.count + 1)
        for edge in edges {
            if !uf.union(edge[0], edge[1]) {
                return edge
            }
        }
        return []
    }
}

// consider when the union fails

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
        let f1 = find(val1)
        let f2 = find(val2)

        if f1 == f2 {
            return false
        }

        if size[f1] < size[f2] {
            parent[f1] = f2
            size[f2] += size[f1] 
        } else {
            parent[f2] = f1
            size[f1] += size[f2]
        }
        count -= 1
        return true
    }
}
