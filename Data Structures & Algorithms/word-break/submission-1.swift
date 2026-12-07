class Solution {
    func wordBreak(_ s: String, _ wordDict: [String]) -> Bool {
        var memo = [Substring: Bool]()
        return wordsBreak(s[...], wordDict, &memo)
    }

    private func wordsBreak(_ s: Substring, _ words: [String], _ memo: inout [Substring: Bool]) -> Bool {
        if let res = memo[s] { return res }
        if s == "" { return true }

        for word in words {
            if s.hasPrefix(word) {
                if wordsBreak(s.dropFirst(word.count), words, &memo) == true {
                    memo[s] = true
                    return true
                }
            }
        }

        memo[s] = false
        return false
    }
}
