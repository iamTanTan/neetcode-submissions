/**
 * Definition of Interval:
 * class Interval {
 *     var start: Int
 *     var end: Int
 *     init(_ start: Int, _ end: Int) {
 *         self.start = start
 *         self.end = end
 *     }
 * }
 */

class Solution {
    func canAttendMeetings(_ intervals: [Interval]) -> Bool {
        if intervals.count < 2 {
            return true
        }
        
        let intervalsSorted = intervals.sorted { $0.start < $1.start }

        for index in 1..<intervalsSorted.count {
            let meeting1 = intervalsSorted[index - 1]
            let meeting2 = intervalsSorted[index]

            if meeting1.end > meeting2.start {
                return false
            }
        }

        return true
    }
}
