require_relative "roman_numerals"

def dotest(roman, expected)
  it "Roman #{roman.inspect} should be #{expected}" do
    expect(solution(roman)).to eq expected
  end
end

describe "Basic tests" do
  dotest('I', 1)
  dotest('IV', 4)
  dotest('XIV', 14)
  dotest('XIX', 19)
  dotest('XXI', 21)
  dotest('XL', 40)
  dotest('XC', 90)
  dotest('CD', 400)
  dotest('M', 1000)
  dotest('MDCLXVI', 1666)
  dotest('MM', 2000)
  dotest('MMVIII', 2008)
  dotest('MMMDCCCLXXXVIII', 3888)
  dotest('MMMCMXCIX', 3999)
end


describe "Random tests" do
  roman_numbers = [
    ['M', 1000], ['CM', 900], ['D', 500], ['CD', 400],
    ['C', 100], ['XC', 90], ['L', 50], ['XL', 40],
    ['X', 10], ['IX', 9], ['V', 5], ['IV', 4], ['I', 1]
  ]
  
  to_roman = ->(n) do
    roman = ""
    roman_numbers.each do |symbol, value|
      break if n == 0
      roman << symbol * (n / value)
      n %= value
    end
    return roman    
  end
  
  100.times do
    n = Random.rand(1...4000)
    dotest(to_roman.call(n), n)
  end
end