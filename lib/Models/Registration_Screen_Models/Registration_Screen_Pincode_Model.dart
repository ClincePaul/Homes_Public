class Address {
  final String district;
  final String state;
  final String country;
  final String Name;

  Address({
    required this.district,
    required this.state,
    required this.country,
    required this.Name
  });

  // From JSON: Parse the API response
  factory Address.fromJson(Map<String, dynamic> json) {
    // Check if there are PostOffices available
    List<dynamic> postOffices = json['data'][0]['PostOffice'];

    // Extract the first post office data (or loop through if needed)
    var postOffice = postOffices.isNotEmpty ? postOffices[0] : null;

    if (postOffice != null) {
      return Address(
        district: postOffice['District'] ?? 'Not Available',
        state: postOffice['State'] ?? 'Not Available',
        country: postOffice['Country'] ?? 'Not Available',
        Name: postOffice['Name'] ?? 'Not Available',
      );
    } else {
      return Address(
        district: 'Not Available',
        state: 'Not Available',
        country: 'Not Available',
        Name: 'Not Available'
      );
    }
  }
}
