# https://leetcode.com/problems/valid-palindrome/description/

def is_palindrome(s)
    clean_string = s.downcase.scan(/[a-z0-9]/).join

    right = clean_string.length - 1

    left = 0

    while left < right
      if clean_string[left] != clean_string[right]
        return false
      end

      left+=1
      right-=1
    end

    return true
end