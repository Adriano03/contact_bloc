import 'package:contact_bloc/contacts_bloc/list/bloc/contact_list_bloc.dart';
import 'package:contact_bloc/contacts_bloc/list/contacts_list_page.dart';
import 'package:contact_bloc/contacts_bloc/register_update/bloc/contact_register_update_bloc.dart';
import 'package:contact_bloc/contacts_bloc/register_update/contact_register_update_page.dart';
import 'package:contact_bloc/contacts_cubit/list/contacts_list_cubit_page.dart';
import 'package:contact_bloc/contacts_cubit/list/cubit/contacts_list_cubit.dart';
import 'package:contact_bloc/contacts_cubit/register_update_bloc/contact_register_update_cubit_page.dart';
import 'package:contact_bloc/contacts_cubit/register_update_bloc/cubit/contact_register_update_cubit.dart';
import 'package:contact_bloc/features/bloc_example/bloc/example_bloc.dart';
import 'package:contact_bloc/features/bloc_example/bloc_example_page.dart';
import 'package:contact_bloc/features/bloc_example/bloc_freezed/example_freezed_bloc.dart';
import 'package:contact_bloc/features/bloc_example/bloc_freezed_example_page.dart';
import 'package:contact_bloc/home/home_page.dart';
import 'package:contact_bloc/repositories/contacts_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => ContactsRepository(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Contact Bloc',
        initialRoute: '/home',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        routes: {
          '/home': (_) => const HomePage(),
          '/bloc/example': (_) =>
              BlocProvider(create: (_) => ExampleBloc()..add(ExampleFindNameEvent()), child: const BlocExamplePage()),
          '/bloc/freezed/example': (context) => BlocProvider(
            create: (context) => ExampleFreezedBloc()..add(ExampleFreezedEvent.findNames()),
            child: const BlocFreezedExamplePage(),
          ),
          '/contacts/list': (context) => BlocProvider(
            create: (context) =>
                ContactListBloc(repository: context.read<ContactsRepository>())..add(ContactListFindAll()),
            child: const ContactsListPage(),
          ),
          '/contact/cubit/list': (context) => BlocProvider(
            create: (context) => ContactsListCubit(repository: context.read<ContactsRepository>())..findAll(),
            child: const ContactsListCubitPage(),
          ),
          '/contacts/register/cubit': (context) => BlocProvider(
            create: (context) => ContactRegisterUpdateCubit(repository: context.read<ContactsRepository>()),
            child: const ContactRegisterUpdateCubitPage(),
          ),
          '/contacts/register': (context) => BlocProvider(
            create: (context) => ContactRegisterUpdateBloc(repository: context.read<ContactsRepository>()),
            child: const ContactRegisterUpdatePage(),
          ),
        },
      ),
    );
  }
}
