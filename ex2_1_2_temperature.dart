class Temperature {
  double _celsius;
  Temperature(this._celsius);
  double get celsius => _celsius;
  set celsius(double value) {
    if (value >= -273.15) {
      _celsius = value;
    } else {
      print('ไม่สามารถกำหนดค่าได้ เพราะอุณหภูมิต่ำกว่าศูนย์สัมบูรณ์ (-273.15°C)');
    }
  }
  double get fahrenheit => _celsius * 9 / 5 + 32;
}

void main() {
  Temperature temp = Temperature(25);
  print('อุณหภูมิ: ${temp.celsius} °C');
  print('หลังเปลี่ยนค่า');
  print('อุณหภูมิ: ${temp.fahrenheit} °F');

  temp.celsius = 100;
  print('อุณหภูมิ: ${temp.celsius} °C');
  print('หลังเปลี่ยนค่า');
  print('อุณหภูมิ: ${temp.fahrenheit} °F');
  temp.celsius = -300;
}