class Solution {
    func canFinish(_ numCourses: Int, _ prerequisites: [[Int]]) -> Bool {
        var adjList = [Int: [Int]]()
        var inDegree = [Int: Int]()

        for cNum in 0..<numCourses {
            adjList[cNum] = []
            inDegree[cNum] = 0
        }

        for pair in prerequisites {
            adjList[pair[0], default: []].append(pair[1])
            inDegree[pair[1], default: 0] += 1
        }

        var coursesTaken = 0
        var q = [Int]()
        for (course, indegree) in inDegree {
            if indegree == 0 {
                q.append(course)
            }
        }

        var head = 0

        while head < q.count {
            let course = q[head]
            coursesTaken += 1
            head += 1

            for subsequentCourse in adjList[course, default: []] {
                inDegree[subsequentCourse, default: 0] -= 1
                if inDegree[subsequentCourse] == 0 {
                    q.append(subsequentCourse)
                }
            }
        }

        return coursesTaken == numCourses
    }
}
