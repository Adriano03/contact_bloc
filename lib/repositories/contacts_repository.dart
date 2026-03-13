import 'package:contact_bloc/models/contact_model.dart';
import 'package:dio/dio.dart';

class ContactsRepository {
  final dio = Dio(BaseOptions(baseUrl: 'http://192.168.3.120:8080'));

  Future<List<ContactModel>> findAll() async {
    final response = await dio.get('/contacts');
    return (response.data as List).map((e) => ContactModel.fromMap(e)).toList();
  }

  Future<void> save(ContactModel contact) {
    final map = contact.toMap();

    return dio.post('/contacts', data: map);
  }

  Future<void> update(ContactModel contact) async {
    await dio.put('/contacts/${contact.id}', data: contact.toMap());
  }

  Future<void> delete(int id) async {
    await dio.delete('/contacts/$id');
  }
}
