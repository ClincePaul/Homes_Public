void debugLog(String message) {
  assert(() {
    print(message); // only runs in debug mode
    return true;
  }());
}
//how to use == debugLog('Value is: $value');