import 'package:contact_bloc/contacts_bloc/register_update/bloc/contact_register_update_bloc.dart';
import 'package:contact_bloc/models/contact_model.dart';
import 'package:contact_bloc/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactRegisterUpdatePage extends StatefulWidget {
  const ContactRegisterUpdatePage({super.key});

  @override
  State<ContactRegisterUpdatePage> createState() => _ContactRegisterUpdatePageState();
}

class _ContactRegisterUpdatePageState extends State<ContactRegisterUpdatePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  ContactModel? contact;

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)?.settings.arguments as ContactModel?;
    if (args != null) {
      contact = args;
      _nameController.text = contact!.name;
      _emailController.text = contact!.email;
    }
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register Contact')),
      body: BlocListener<ContactRegisterUpdateBloc, ContactRegisterUpdateState>(
        listenWhen: (_, current) => current is ContactRegisterUpdateSuccessState || current is ContactRegisterUpdateErrorState,
        listener: (context, state) {
          if (state is ContactRegisterUpdateSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(contact != null ? 'Contato atualizado com sucesso!' : 'Contato salvo com sucesso!'),
              ),
            );
            Navigator.pop(context);
          } else if (state is ContactRegisterUpdateErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nome'),
                  validator: (value) => value == null || value.isEmpty ? 'Nome é obrigatório' : null,
                ),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (value) => value == null || value.isEmpty ? 'Email é obrigatório' : null,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (contact != null) {
                        context.read<ContactRegisterUpdateBloc>().add(
                          ContactRegisterUpdateEvent(
                            id: contact!.id!,
                            name: _nameController.text,
                            email: _emailController.text,
                          ),
                        );
                      } else {
                        context.read<ContactRegisterUpdateBloc>().add(
                          ContactRegisterSaveEvent(name: _nameController.text, email: _emailController.text),
                        );
                      }
                    }
                  },
                  child: Text(contact != null ? 'Atualizar' : 'Salvar'),
                ),
                Loader<ContactRegisterUpdateBloc, ContactRegisterUpdateState>(
                  selector: (state) => state is ContactRegisterLoadingState,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
