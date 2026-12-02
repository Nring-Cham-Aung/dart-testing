Function createMultiplier(int multiplier) {
  return (int value) => multiplier * value;
}

void main() {
  var doubleValue = createMultiplier(2);

  // var doubleValue = (int value) => multiplier * value;
  // doubleValue(4)

  print(doubleValue(5)); // Output: 10
}
