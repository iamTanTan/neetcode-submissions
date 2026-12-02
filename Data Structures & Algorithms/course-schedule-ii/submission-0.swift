class Solution {
    func findOrder(_ numCourses: Int, _ prerequisites: [[Int]]) -> [Int] {

        var adjList = [Int: [Int]]()
        var inDegree = [Int: Int]()

        for i in 0..<numCourses {
            adjList[i] = []
            inDegree[i] = 0 
        }

        for pre in prerequisites {
            let c1 = pre[0]
            let c2 = pre[1]

            adjList[c2, default: []].append(c1)
            inDegree[c1, default: 0] += 1
        }

        var q = [Int]()
        var result = [Int]()
        var head = 0

        for (course, indegree) in inDegree {
            if indegree == 0 {
                q.append(course)
            }
        }

        while head < q.count {
            let curr = q[head]
 
            head += 1
            result.append(curr)

            for subsequent in adjList[curr, default: []] {
                inDegree[subsequent, default: 0] -= 1
                if inDegree[subsequent] == 0 {
                    q.append(subsequent)
                }
            }
        }

        return result.count == numCourses ? result : []
    }
}
