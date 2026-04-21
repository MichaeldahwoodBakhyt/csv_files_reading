import 'user.dart';

List<User> parseCSV(String csvData) {
  List<String> lines = csvData.split('\n');

 
  if (lines.isNotEmpty) {
    lines.removeAt(0);
  }

  List<User> users = [];

  for (var line in lines) {
    if (line.trim().isEmpty) continue;

    List<String> data = line.split(',');

 
    if (data.length < 4) continue;

    int age = int.tryParse(data[2]) ?? 0;

    users.add(User(data[0], data[1], age, data[3]));
  }

  return users;
}
