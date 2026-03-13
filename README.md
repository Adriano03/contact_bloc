# contact_bloc

## Visão geral

Este projeto é uma aplicação de exemplo construído para aprimorar o uso de padrões de gerenciamento de estado em Flutter, com foco em:

- **BLoC (flutter_bloc)**
- **Cubit (flutter_bloc)**
- **Freezed** para classes imutáveis, estados e eventos
- **CRUD simples de contatos** (Criar, Ler, Atualizar, Excluir)

O objetivo principal é o desenvolvimento de telas e fluxo de estado (BLoC/Cubit), não arquitetura complexa. A arquitetura aqui é propositalmente simples para permitir foco no aprendizado de padrões de estado.

## Tecnologias e versões

- Flutter: **3.41.4**
- Dart: **3.11.1**
- Dependências principais:
  - bloc
  - flutter_bloc
  - freezed_annotation
  - build_runner
  - freezed

## Estrutura de pastas (resumo)

- `lib/main.dart`: configura rotas e providers de bloc/cubit
- `lib/repositories/contacts_repository.dart`: camada de dados e operações CRUD simuladas
- `lib/models/contact_model.dart`: modelo de contato
- `lib/home/home_page.dart`: menu principal com opções de fluxos
- `lib/contacts_bloc/`: implementação em BLoC para listagem e cadastro/atualização de contatos
- `lib/contacts_cubit/`: versão Cubit do mesmo CRUD para comparação
- `lib/features/bloc_example/`: exemplos didáticos de bloc e bloc com freezed
- `lib/widgets/loader.dart`: componente de carregamento reutilizável

## Conceitos abordados

### 1) BLoC e Cubit

- **BLoC**: usa eventos e estados para modelar lógica; ideal para fluxos mais complexos e ações explícitas.
- **Cubit**: uma forma mais simples do BLoC; usa métodos diretos para emitir estados.

### 2) Freezed

- Gera classes imutáveis e matcher-friendly (`when`, `maybeWhen`) para estados e eventos.
- Facilita manutenção e reduz boilerplate para estados com variantes.

### 3) CRUD de contatos

A aplicação implementa:
- Listagem de contatos
- Registro (criar contato)
- Atualização de contato
- Exclusão de contato

### 4) Separação de responsabilidades

- Tela (UI) e lógica de negócio (BLoC/Cubit) estão separados.
- Dados são fornecidos por `ContactsRepository`, permitindo fácil adaptação para APIs reais.

## Backend (json_rest_server)

Para este projeto, usamos um backend local simples com o pacote `json_rest_server` (versão **3.2.1**) da Academia do Flutter.

- O backend é apenas uma API REST simulada com JSON para permitir chamadas CRUD de contatos.
- Ele deve ser inicializado antes de executar o app se você quiser testar integração com backend real.
- A camada de repositório (`ContactsRepository`) está preparada para trocar facilmente para qualquer fonte de dados.

## Como usar

1. Clone ou abra o projeto
2. Execute:

```bash
flutter pub get
flutter run
```

3. Navegue pelo menu de `home`:
   - Exemplos de bloc
   - Exemplos de bloc + freezed
   - Lista e cadastro de contatos usando BLoC
   - Lista e cadastro de contatos usando Cubit

## Dicas de estudo

- Não se preocupe com arquitetura perfeita: aqui o foco é dominar o fluxo de estado (eventos → estados → UI).
- Compare as implementações em `contacts_bloc` vs `contacts_cubit` para entender diferenças práticas.
- Use `build_runner` para regenerar classes `freezed` quando fizer alterações em modelos/eventos:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

 
