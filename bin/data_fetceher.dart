import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> fetchUser() async {
  print('Fetching Data......');

  try {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      print('Data Recieved!');
      print('Name:  ${data['name']}');
      print('E-mail:  ${data['email']}');
      print('UserName:  ${data['username']}');
    } else {
      print('Request Failed: ${response.statusCode}');
    }
  } catch (e) {
    print('Error: $e');
  }
}

void main() async {
  await fetchUser();
}
