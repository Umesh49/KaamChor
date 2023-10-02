class CountryData {
  String selectedCountry = 'Select';
  String selectedState = 'Select';
  String selectedCity = 'Select';

  List<String> countries = ['Select', 'India', 'US', 'Germany'];
  List<String> states = ['Select'];
  List<String> cities = ['Select'];

  Map<String, List<String>> countryData = {
    'India': ['Maharashtra', 'Tamil Nadu', 'Gujarat'],
    'US': ['New York', 'California', 'Texas'],
    'Germany': ['Berlin', 'Munich', 'Hamburg'],
  };

  Map<String, List<String>> stateData = {
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Thane', 'Nashik'],
    'Tamil Nadu': [
      'Chennai',
      'Coimbatore',
      'Madurai',
      'Tiruchirappalli',
      'Salem'
    ],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot', 'Bhavnagar'],
    'New York': [
      'New York City',
      'Buffalo',
      'Rochester',
      'Yonkers',
      'Syracuse'
    ],
    'California': [
      'Los Angeles',
      'San Diego',
      'San Jose',
      'San Francisco',
      'Fresno'
    ],
    'Texas': ['Houston', 'San Antonio', 'Dallas', 'Austin', 'Fort Worth'],
    'Berlin': [
      'Berlin City',
      'Potsdam',
      'Cottbus',
      'Frankfurt (Oder)',
      'Eberswalde'
    ],
    'Munich': [
      'Munich City',
      'Augsburg',
      'Regensburg',
      'Ingolstadt',
      'Landshut'
    ],
    'Hamburg': ['Hamburg City', 'Lübeck', 'Kiel', 'Schwerin', 'Rostock'],
  };

  void initState() {
    selectedCountry = countries[0];
    states = [selectedState];
    cities = [selectedCity];
  }

  void updateCountry(String value) {
    selectedCountry = value;
    if (selectedCountry == 'Select') {
      states = ['Select'];
      selectedState = 'Select';
      cities = ['Select'];
      selectedCity = 'Select';
    } else {
      states = countryData[selectedCountry]!;
      selectedState = states[0];
      cities = stateData[selectedState]!;
      selectedCity = cities[0];
    }
  }

  void updateState(String value) {
    selectedState = value;
    if (selectedState == 'Select') {
      cities = ['Select'];
      selectedCity = 'Select';
    } else {
      cities = stateData[selectedState]!;
      selectedCity = cities[0];
    }
  }
}
