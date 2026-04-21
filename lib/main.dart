import 'user.dart';
import 'utils.dart';

void main() {
  String csv = '''
name,email,age,city
michael,michaeldawod@mail.com,23,Tema
Ali,ali@mail.com,30,Giza
''';

  List<User> users = parseCSV(csv);

  for (var user in users) {
    print('${user.name} - ${user.age}');
  }
}
