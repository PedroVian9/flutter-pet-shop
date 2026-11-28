/// Registro imutável. A lista na tela inicial mantém os dados apenas em memória.
class Pet {
  const Pet({required this.name, required this.species, required this.tutor});

  final String name;
  final String species;
  final String tutor;
}
