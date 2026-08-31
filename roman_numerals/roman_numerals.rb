def solution(roman)
  # when a smaller numeral symbol precedes a larger one, subtraction is implied

  dictionary = { "i" => 1, "v" => 5, "x" => 10, "l" => 50, "c" => 100, "d" => 500, "m" => 1000 }

  roman_array = roman.downcase.chars

  roman_array.map! do |letter|
    dictionary[letter] 
  end

  total = 0

  roman_array.each_with_index do |number, index|      
    if roman_array[index + 1] && number < roman_array[index + 1]
      total -= number
    else
      total += number
    end
  end

  total
end