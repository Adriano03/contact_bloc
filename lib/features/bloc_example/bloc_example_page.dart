import 'package:contact_bloc/features/bloc_example/bloc/example_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocExamplePage extends StatelessWidget {
  const BlocExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bloc Example')),
      // BlocListener: reage a mudanças de estado para efeitos colaterais (ex: SnackBar, log, navegação)
      body: BlocListener<ExampleBloc, ExampleState>(
        // listenWhen: controla quando o listener deve ser chamado; útil para evitar reações desnecessárias a mudanças de estado
        listenWhen: (previous, current) {
          if (previous is ExampleInitialState && current is ExampleStateData) {
            if (current.names.length > 5) {
              return true;
            }
          }
          return false;
        },
        listener: (context, state) {
          if (state is ExampleStateData) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('A quantidade de nomes é ${state.names.length}')));
          }
        },
        child: Column(
          children: [
            // BlocConsumer: combina Listener + Builder em um só; útil quando quer reconstruir UI e reagir ao mesmo tempo
            BlocConsumer<ExampleBloc, ExampleState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is ExampleStateData) {
                  return Text('Quantidade de nomes: ${state.names.length}');
                }
                return SizedBox.shrink();
              },
            ),

            // BlocSelector: reconstrói apenas a parte da UI que depende de um valor específico do state; usado para otimizar rebuilds, por exemplo, mostrar spinner de loading sem atualizar toda a tela.
            BlocSelector<ExampleBloc, ExampleState, bool>(
              selector: (state) {
                if (state is ExampleInitialState) {
                  return true;
                }
                return false;
              },
              builder: (context, showLoader) {
                if (showLoader) {
                  return Expanded(child: Center(child: CircularProgressIndicator()));
                }
                return SizedBox.shrink();
              },
            ),

            BlocSelector<ExampleBloc, ExampleState, List<String>>(
              selector: (state) {
                if (state is ExampleStateData) {
                  return state.names;
                }
                return [];
              },
              builder: (context, names) {
                return Expanded(
                  child: ListView.builder(
                    // shrinkWrap: true,
                    itemCount: names.length,
                    itemBuilder: (context, index) {
                      final name = names[index];
                      return ListTile(
                        title: Text(name),
                        onTap: () {
                          context.read<ExampleBloc>().add(ExampleRemoveNameEvent(name: name));
                        },
                        trailing: Icon(Icons.delete),
                      );
                    },
                  ),
                );
              },
            ),

            // BlocBuilder: reconstrói widgets quando o estado muda; ideal para UI reativa
            // BlocBuilder<ExampleBloc, ExampleState>(
            //   builder: (context, state) {
            //
            //     if (state is ExampleStateData) {
            //       return ListView.builder(
            //         shrinkWrap: true,
            //         itemCount: state.names.length,
            //         itemBuilder: (context, index) {
            //           final name = state.names[index];
            //           return ListTile(title: Text(name));
            //         },
            //       );
            //     }
            //     return Center(child: Text('Nenhum nome cadastrado'));
            //   },
            // ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          context.read<ExampleBloc>().add(
            ExampleAddNameEvent(name: 'Novo nome ${DateTime.now().millisecondsSinceEpoch}'),
          );
        },
      ),
    );
  }
}
