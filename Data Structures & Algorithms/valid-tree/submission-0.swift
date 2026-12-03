class Solution {
    // need count == 1 and all unions to succeed (no cycle)
    func validTree(_ n: Int, _ edges: [[Int]]) -> Bool {
        let uf = UnionFind(n)
        for e in edges {
            if !uf.union(e[0], e[1]) {
                return false
            }
        }

        return uf.count == 1
    }
}

class UnionFind {
    private var parent: [Int]
    private var size: [Int]
    var count: Int // connected components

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
        let p1 = find(val1)
        let p2 = find(val2)

        if p1 == p2 {
            return false
        }

        if size[p1] < size[p2] {
            parent[p1] = p2
            size[p2] += size[p1]
        } else {
            parent[p2] = p1
            size[p1] += size[p2]
        }
        count -= 1
        return true
    }

}
