class Solution {
    func foreignDictionary(_ words: [String]) -> String {
        
        var adjList = [Character: [Character]]()
        var inDegree = [Character: Int]()

        for word in words {
            for c in word {
                adjList[c] = []
                inDegree[c] = 0
            }
        }

        for i in 1..<words.count {
            let word1 = words[i - 1]
            let word2 = words[i]

            let minLen = min(word1.count, word2.count)

            if word1.count > word2.count && word1.prefix(minLen) == word2.prefix(minLen) {
                return ""
            }

            for (c1, c2) in zip(word1, word2) {
                if c1 != c2 {
                    adjList[c1, default: []].append(c2)
                    inDegree[c2, default: 0] += 1
                    break
                }
            }
        }

        var q = [[Character]]()
        var head = 0
        var next = [Character]()
        var result = [Character]()

        for (c, count) in inDegree {
            if count == 0 {
                next.append(c)
            }
        }

        q.append(next)

        while head < q.count {
            let elements = q[head]
            head += 1
            next = []
            
            for e in elements {
                result.append(e)
                for future in adjList[e, default: []] {
                    inDegree[future, default: 0] -= 1
                    if inDegree[future] == 0 {
                        next.append(future)
                    }
                }
            }

            if !next.isEmpty {
                q.append(next)
            }
        }

        return inDegree.count == result.count ? String(result) : ""
    }
}
