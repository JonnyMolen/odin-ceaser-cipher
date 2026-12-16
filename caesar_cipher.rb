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
def alphabet_array
  ('a'..'z').to_a
end

# Shifts each letter in the word by the shift amount
def caesar_cipher(word, shift)
  # Get the alphabet to look letters up in
  alphabet = alphabet_array

  # Starts empty; each shifted character gets added on
  result = ""

  # Go through the word one character at a time
  word.each_char do |char|
    # Only shift letters; spaces and punctuation skip to the else
    if alphabet.include?(char.downcase)
      # Find the letter's position in the alphabet (0-25)
      index = alphabet.index(char.downcase)

      # Add the shift and wrap past "z" back to "a"
      new_index = (index + shift) % 26
      new_letter = alphabet[new_index]

      # Keep capital letters capital
      if char == char.upcase
        new_letter = new_letter.upcase
      end

      # Add the shifted letter to the result
      result += new_letter
    else
      # Not a letter, so add it unchanged
      result += char
    end
  end

  # Return the finished string
  result
end

puts caesar_cipher("What a string", 5)