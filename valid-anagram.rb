# https://leetcode.com/problems/valid-anagram/description/
# Given two strings s and t, return true if t is an anagram of s, and false otherwise.

s = "anagram"
t = "nagaram"

def is_anagram(s, t)
    count = Hash.new(0)

    return false if s.size != t.size

    s.chars do |ch|
      count[ch] += 1
    end

    t.chars do |ch|
      count[ch] -= 1
    end

    count.values.all?(&:zero?)
end
