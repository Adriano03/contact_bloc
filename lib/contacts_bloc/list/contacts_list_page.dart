// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:contact_bloc/contacts_bloc/list/bloc/contact_list_bloc.dart';
import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactsListPage extends StatelessWidget {
  const ContactsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact List')),
      body: BlocListener<ContactListBloc, ContactListState>(
        listenWhen: (_, state) => state is ContactListErrorState,
        listener: (_, state) {
          log(state.toString());
          if (state is ContactListErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: RefreshIndicator(
          onRefresh: () async => context.read<ContactListBloc>().add(ContactListFindAll()),
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                child: Column(
                  children: [
                    Loader<ContactListBloc, ContactListState>(selector: (state) => state is ContactListLoadingState),
                    BlocSelector<ContactListBloc, ContactListState, List<ContactModel>>(
                      selector: (state) {
                        if (state is ContactListDataState) {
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
                              trailing: IconButton(onPressed: () {
                                context.read<ContactListBloc>().add(ContactListDelete(contact.id!));
                              }, icon: Icon(Icons.delete)),
                              onTap: () async {
                                await Navigator.of(context).pushNamed('/contacts/register', arguments: contact).then((
                                  _,
                                ) {
                                  context.read<ContactListBloc>().add(ContactListFindAll());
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
          await Navigator.of(context).pushNamed('/contacts/register').then((_) {
            context.read<ContactListBloc>().add(ContactListFindAll());
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
