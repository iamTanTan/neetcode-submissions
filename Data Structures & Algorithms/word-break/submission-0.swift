class Solution {
    func wordBreak(_ s: String, _ wordDict: [String]) -> Bool {
        var memo = [String: Bool]()
        return wordsBreak(s, wordDict, &memo)
    }

    private func wordsBreak(_ s: String, _ words: [String], _ memo: inout [String: Bool]) -> Bool {
        if let res = memo[s] { return res }
        if s == "" { return true }

        for word in words {
            if s.hasPrefix(word) {
                if wordsBreak(String(s.dropFirst(word.count)), words, &memo) == true {
                    memo[s] = true
                    return true
                }
            }
        }

        memo[s] = false
        return false
    }
}
