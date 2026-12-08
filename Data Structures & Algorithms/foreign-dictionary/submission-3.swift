class Solution {
    func foreignDictionary(_ words: [String]) -> String {
        var adjList = [Character: [Character]]()
        var indegree = [Character: Int]()

        for word in words {
            for c in word {
                adjList[c] = []
                indegree[c] = 0
            }
        }

        for i in 1..<words.count {
            let prev = words[i - 1]
            let curr = words[i]

            let minLen = min(prev.count, curr.count)

            if prev.count > curr.count && curr.prefix(minLen) == prev.prefix(minLen) {
                return ""
            }

            for (pc, cc) in zip(prev, curr) {
                if pc != cc {
                    adjList[pc, default: []].append(cc)
                    indegree[cc, default: 0] += 1
                    break
                }
            }
        }


        // topological sort (find indegree 0)
        var q = [Character]()
        var head = 0
        var res = ""
        for (c, count) in indegree {
            if count == 0 {
                q.append(c)
            }
        }
        
        while head < q.count {
            let current = q[head]
            res = "\(res)\(current)"
            head += 1

            for next in adjList[current, default: []] {
                indegree[next, default: 0] -= 1
                if indegree[next] == 0 {
                    q.append(next)
                }
            }
        }

        return res.count == indegree.count ? res : ""
    }
}
