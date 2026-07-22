
def caesar_cipher(string, shift_key)
  alpha = ["a", "b", "c", "d", "e", "f", "g","h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w","x", "y", "z"]
  upper_alpha = alpha.map(&:upcase)
  string.each_char.with_index.map do |char, index|
    if alpha.include?(char)
      char = alpha[alpha.index(char) + shift_key>25 ? alpha.index(char) + shift_key - 26 : alpha.index(char) + shift_key]
      puts char
    end
    if upper_alpha.include?(char)
      char = upper_alpha[upper_alpha.index(char) + shift_key]
      puts char
    end
  end
  return string
end

string = gets.chomp
shift_key = gets.chomp.to_i

caesar_cipher(string, shift_key)
