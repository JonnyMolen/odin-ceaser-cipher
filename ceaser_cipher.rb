# Ceaser Cipher Assignment:
# Make the alphabet array
# Go through the string one character at a time
# Not a letter? Keep it as is and move on
# Remember whether it's a capital
# Make it lowercase and find its index
# Add the shift
# Wrap with the remainder of dividing by 26
# Grab the letter at the new index
# Make it a capital again if it was one
# Join all the characters and return the string

# generates an array of the alphabet
def alphebet_array
  ('a'..'z').to_a
end

#for loop cylcing through each letter in the string and shifting it by the shift value
def ceaser_cipher(string, shift)
  alphabet = alphebet_array
  new_string = ''
  string.each_char do |char|
    if alphabet.include?(char.downcase)
      is_capital = char == char.upcase
      index = alphabet.index(char.downcase)
      new_index = (index + shift) % 26
      new_char = alphabet[new_index]
      new_char.upcase! if is_capital
      new_string += new_char
    else
      new_string += char
    end
  end
  new_string
end


# Example usage:
puts ceaser_cipher("Hello, World!", 3) # "Khoor, Zruog!"