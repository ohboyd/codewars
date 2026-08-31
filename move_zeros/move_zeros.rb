def moveZeros(arr) 
  full_length = arr.size

  arr.delete(0)
  (full_length - arr.size).times { arr << 0 }

  arr
end