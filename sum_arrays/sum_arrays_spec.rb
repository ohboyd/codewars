require_relative "sum_arrays"

def dotest(numbers, expected)
  it "numbers = #{numbers}" do
    expect(sum(numbers)).to be_within(1e-5).of expected
  end
end

describe "Fixed tests" do
  dotest([1, 5.2, 4, 0, -1], 9.2)
  dotest([], 0)
  dotest([-2.398], -2.398)
end