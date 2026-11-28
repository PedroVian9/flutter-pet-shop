# Flutter Pet Shop

Projeto acadêmico de um aplicativo Flutter para gerenciar registros de animais de um pet shop localmente.

## Pata & Companhia

Aplicativo com cadastro, listagem, edição e exclusão de animais. Cada registro contém **Nome do animal**, **Espécie** e **Tutor**. Os três campos são obrigatórios, rejeitam valores compostos apenas por espaços e são salvos sem espaços nas extremidades.

Os registros ficam em uma lista em memória e a interface é atualizada com `setState`. Fechar ou reiniciar o aplicativo limpa os dados. A lista começa vazia; o exemplo Bidu / Cão / Ana pode ser cadastrado pelo formulário.

## Prints da aplicação

Capturas da interface real renderizada pelo Flutter em uma área de 420 × 900 pixels.

| Lista vazia | Cadastro | Validação |
|---|---|---|
| ![Lista vazia](docs/screenshots/01-lista-vazia.png) | ![Formulário de cadastro](docs/screenshots/02-cadastro.png) | ![Validação dos campos obrigatórios](docs/screenshots/03-validacao.png) |

| Listagem com Bidu | Edição | Exclusão |
|---|---|---|
| ![Animal cadastrado](docs/screenshots/04-listagem.png) | ![Formulário preenchido para edição](docs/screenshots/05-edicao.png) | ![Confirmação de exclusão](docs/screenshots/06-exclusao.png) |

## Como executar

Instale o [Flutter SDK](https://docs.flutter.dev/install) 3.50 ou superior (Dart 3.14 ou superior) e configure a plataforma desejada. A interface usa o pacote oficial `material_ui`. Na pasta do projeto, execute:

```sh
flutter pub get
flutter run
```

Para executar no navegador:

```sh
flutter run -d chrome
```

O repositório inclui os arquivos das plataformas Android, iOS, Web e Windows. A compilação para iOS requer macOS e Xcode; cada plataforma requer seu ambiente de desenvolvimento correspondente.

## Como usar

1. Toque em **Cadastrar animal**, preencha os três campos e selecione **Salvar cadastro**.
2. Toque em um animal da lista para abrir seus dados e selecione **Salvar alterações** para atualizar o registro.
3. Toque na lixeira do animal e confirme em **Excluir** para removê-lo. **Cancelar** mantém o cadastro.

## Verificação

```sh
flutter analyze
flutter test
```

Os testes cobrem cadastro, remoção de espaços nas extremidades, edição sem duplicação, exclusão, cancelamento, campos vazios ou com apenas espaços e edição de animais com nomes iguais.

Para recriar os prints:

```sh
flutter test tool/capture_screenshots_test.dart --update-goldens
```

## Organização

- `lib/main.dart`: aplicativo, tema e localização em português.
- `lib/models/pet.dart`: modelo de registro do animal.
- `lib/screens/pet_list_screen.dart`: lista em memória e operações com `setState`.
- `lib/screens/pet_form_screen.dart`: formulário compartilhado entre cadastro e edição.
- `lib/theme.dart`: cores da interface.
- `test/pet_shop_test.dart`: testes de comportamento.
- `docs/screenshots/`: capturas usadas neste README.

---

O enunciado e as instruções de entrega estão preservados abaixo para orientar a implementação e a avaliação.

## Instruções de entrega

A prova deverá ser entregue via link pelo Microsoft Teams referente a disciplina que você está cursando atualmente, no formulário de entrega digite o seu nome completo. Copie o enunciado da questão e cole o link público do github para que o professor saiba o contexto de qual questão deverá ser avaliada. Escreva seu nome legível para facilitar a identificação na prova.

O repositório público deve conter o projeto Flutter completo, incluindo os arquivos Dart e pubspec.yaml.

Verifique se o link abre sem autenticação.

---

## Questão única (10,0 pontos)

Desenvolva um aplicativo Flutter para pet shop, permitindo gerenciar registros localmente. Cada registro deverá conter três campos de texto obrigatórios: Nome do animal, Espécie e Tutor.

### 1. Listagem

Apresente os registros em uma lista, exibindo Nome do animal como título e os outros dois campos como informações complementares.

### 2. Cadastro

Disponibilize um botão para abrir uma tela de formulário com os três campos e salvar um novo registro.

### 3. Edição

Ao selecionar um registro, abra o formulário preenchido e permita alterar os dados sem criar uma duplicata.

### 4. Exclusão

Disponibilize uma ação para remover o registro selecionado da lista.

### 5. Validação

Impeça o salvamento de campos vazios ou contendo apenas espaços. Atualize a lista imediatamente após cada operação.

### Exemplo de registro para teste

- Nome do animal: Bidu;
- Espécie: Cão;
- Tutor: Ana.

### Requisitos técnicos

Use uma lista em memória, StatefulWidget, setState e navegação entre telas.

Não é necessário banco de dados, API REST, autenticação ou persistência após fechar o aplicativo.

### Pontuação

| Critério | Pontuação |
|---|---:|
| Interface | 1,0 |
| Cadastro | 2,0 |
| Listagem | 2,0 |
| Edição | 2,0 |
| Exclusão | 2,0 |
| Validação e atualização | 1,0 |
| **Total** | **10,0** |
