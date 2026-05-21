# frozen_string_literal: true

class CaesarCipher
  LETTERS = {
    1 => 'a',
    2 => 'b',
    3 => 'c',
    4 => 'd',
    5 => 'e',
    6 => 'f',
    7 => 'g',
    8 => 'h',
    9 => 'i',
    10 => 'j',
    11 => 'k',
    12 => 'l',
    13 => 'm',
    14 => 'n',
    15 => 'o',
    16 => 'p',
    17 => 'q',
    18 => 'r',
    19 => 's',
    20 => 't',
    21 => 'u',
    22 => 'v',
    23 => 'w',
    24 => 'x',
    25 => 'y',
    26 => 'z'
  }.freeze
  def self.code(string, shift)
    word_array = string.split
    result = word_array.map do |word|
      word.split('').map do |letter|
        if LETTERS.values.include?(letter.downcase)
          up_case = letter.upcase == letter
          index = LETTERS.key(letter.downcase)
          if up_case
            LETTERS[((index + shift) % 26).zero? ? 26 : (index + shift) % 26].upcase
          else
            LETTERS[((index + shift) % 26).zero? ? 26 : (index + shift) % 26]
          end
        else
          letter
        end
      end.join('')
    end.join(' ')
    puts result
  end

  def self.decode(string)
    word_array = string.split
    25.times do |num|
      shift = num + 1
      result = word_array.map do |word|
        word.split('').map do |letter|
          if LETTERS.values.include?(letter.downcase)
            up_case = letter.upcase == letter
            index = LETTERS.key(letter.downcase)
            if up_case
              LETTERS[((index + shift) % 26).zero? ? 26 : (index + shift) % 26].upcase
            else
              LETTERS[((index + shift) % 26).zero? ? 26 : (index + shift) % 26]
            end
          else
            letter
          end
        end.join('')
      end.join(' ')
      puts result
    end
  end

  def self.get_shift
    puts 'Enter the shift value for the cipher:'
    shift = gets.chomp.to_i
    if shift > 26
      shift %= 26
    elsif shift < 1
      shift = (26 + shift) % 26
    end
    shift
  end

  def self.get_string
    puts "Enter the string you want to use Caesar's cipher on:"
    gets.chomp
  end

  def self.decode?
    puts "Type 'decode' to decode a phrase coded with the Caesar's cipher.
    Otherwise you can code a phrase with a custom shift value."
    gets.chomp.downcase == 'decode'
  end
end

# if CaesarCipher.decode?
#   CaesarCipher.decode(CaesarCipher.get_string)
# else
#   CaesarCipher.code(CaesarCipher.get_string,
#                     CaesarCipher.get_shift)
# end
