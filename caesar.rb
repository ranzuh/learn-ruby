def caesar_cipher(input_string, shift_factor)
    cipher = ""
    input_string.each_char do |char|
        if char.downcase >= "a" && char.downcase <= "z"
            char_byte = char.downcase().ord
            next_char_byte = char_byte + shift_factor
            if next_char_byte > "z".ord
                next_char_byte = next_char_byte - "z".ord + "a".ord - 1
            end
            if char >= "A" && char <= "Z"
                cipher += next_char_byte.chr.upcase
            else
                cipher += next_char_byte.chr
            end
        else
            cipher += char
        end
    end

    return cipher
end

puts caesar_cipher("What a string!", 5)

throw "Error" unless caesar_cipher("ABC ", 1) == "BCD "
throw "Error" unless caesar_cipher("abc!", 1) == "bcd!"
