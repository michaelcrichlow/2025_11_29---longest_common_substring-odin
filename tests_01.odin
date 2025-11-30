package test

import "core:fmt"
import "core:strings"
import "core:time"
print :: fmt.println

main :: proc() {
    print(longest_common_substring("ABABC", "BABCA"))
    print(longest_common_substring("abcapple", "apple"))
    print(longest_common_substring("apple", "abcapple"))

    iterations := 1_000
    total_time := time.Duration(0)
    
    for _ in 0 ..< iterations {
        start := time.now()
        // code to test goes here
        longest_common_substring("ABABC", "BABCA")
        longest_common_substring("abcapple", "apple")
        longest_common_substring("apple", "abcapple")
    
        total_time += time.since(start)
    }
    print("Average time:", int(total_time) / iterations, "ns")

    // OUTPUT:
    // BABC
    // apple
    // apple
}

longest_common_substring :: proc(s1, s2: string) -> string {
    lcs := ""
    max_length := 0
    shorter_word, longer_word := find_shorter_and_longer_word(s1, s2)

    for i in 0 ..< len(shorter_word) {
        for j in i+1 ..< len(shorter_word) + 1 {
            if strings.contains(longer_word, shorter_word[i:j]) {
                if len(shorter_word[i:j]) > max_length {
                    max_length = len(shorter_word[i:j])
                    lcs = shorter_word[i:j]
                }
            }
        }
    }

    return lcs
}


find_shorter_and_longer_word :: proc(s1, s2: string) -> (string, string) {
    if len(s1) < len(s2) {
        return s1, s2
    }
    return s2, s1
}

// another approach
longest_common_substring_02 :: proc(s1, s2: string) -> string {
    n := len(s1)
    m := len(s2)

    // 2D table: dp[i][j] = length of longest common suffix of s1[..i] and s2[..j]
    dp := make([dynamic][dynamic]int, context.temp_allocator)
    for i in 0 ..< n+1 {
        row := make([dynamic]int, context.temp_allocator)
        append(&dp, row)
        for j in 0 ..< m+1 {
            append(&dp[i], 0)
        }
    }

    max_len := 0
    end_pos := 0

    for i in 1 ..< n+1 {
        for j in 1 ..< m+1 {
            if s1[i-1] == s2[j-1] {
                dp[i][j] = dp[i-1][j-1] + 1
                if dp[i][j] > max_len {
                    max_len = dp[i][j]
                    end_pos = i
                }
            } else {
                dp[i][j] = 0
            }
        }
    }

    if max_len == 0 {
        return ""
    }
    return s1[end_pos-max_len : end_pos]
}

