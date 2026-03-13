// ignore_for_file: use_build_context_synchronously

import 'package:contact_bloc/contacts_cubit/list/cubit/contacts_list_cubit.dart';
import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactsListCubitPage extends StatelessWidget {
  const ContactsListCubitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Cubit')),
      body: BlocListener<ContactsListCubit, ContactsListCubitState>(
        listenWhen: (_, state) => state is ContactsListCubitError,
        listener: (_, state) {
          if (state is ContactsListCubitError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: RefreshIndicator(
          onRefresh: () async => context.read<ContactsListCubit>().findAll(),
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                child: Column(
                  children: [
                    Loader<ContactsListCubit, ContactsListCubitState>(
                      selector: (state) => state is ContactsListCubitLoading,
                    ),
                    BlocSelector<ContactsListCubit, ContactsListCubitState, List<ContactModel>>(
                      selector: (state) {
                        if (state is ContactsListCubitData) {
                          return state.contacts;
                        }
                        return [];
                      },

                      builder: (_, contacts) {
                        return ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: contacts.length,
                          itemBuilder: (_, index) {
                            final contact = contacts[index];
                            return ListTile(
                              title: Text(contact.name),
                              subtitle: Text(contact.email),
                              trailing: IconButton(
                                onPressed: () {
                                  context.read<ContactsListCubit>().delete(id: contact.id!);
                                },
                                icon: Icon(Icons.delete),
                              ),
                              onTap: () async {
                                await Navigator.of(
                                  context,
                                ).pushNamed('/contacts/register/cubit', arguments: contact).then((_) {
                                  context.read<ContactsListCubit>().findAll();
                                });
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).pushNamed('/contacts/register/cubit').then((_) {
            context.read<ContactsListCubit>().findAll();
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
