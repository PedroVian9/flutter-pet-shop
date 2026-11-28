import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../models/pet.dart';
import 'pet_form_screen.dart';

class PetListScreen extends StatefulWidget {
  const PetListScreen({super.key, this.initialPets = const []});

  final List<Pet> initialPets;

  @override
  State<PetListScreen> createState() => _PetListScreenState();
}

class _PetListScreenState extends State<PetListScreen> {
  late final List<Pet> _pets = List.of(widget.initialPets);

  Future<void> _openForm({Pet? pet}) async {
    final result = await Navigator.of(context).push<Pet>(
      MaterialPageRoute(builder: (_) => PetFormScreen(pet: pet)),
    );
    if (!mounted || result == null) return;
    setState(() {
      if (pet == null) {
        _pets.add(result);
      } else {
        // Substitui o registro original, mesmo quando há nomes iguais.
        _pets[_pets.indexOf(pet)] = result;
      }
    });
    _notify(pet == null ? 'Animal cadastrado!' : 'Cadastro atualizado!');
  }

  void _notify(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _delete(Pet pet) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir cadastro?'),
        content: Text('O cadastro de ${pet.name} será removido da lista.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFAB403B)),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    setState(() => _pets.remove(pet));
    _notify('Cadastro excluído.');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                    sliver: SliverToBoxAdapter(child: _header()),
                  ),
                  if (_pets.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: _EmptyState(),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 110),
                      sliver: SliverList.separated(
                        itemCount: _pets.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, index) {
                          final pet = _pets[index];
                          return Card(
                            margin: EdgeInsets.zero,
                            color: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: const BorderSide(color: Color(0xFFE1E7DF)),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20)),
                              leading: const CircleAvatar(
                                backgroundColor: Color(0xFFEDF3E7),
                                foregroundColor: teal,
                                child: Icon(Icons.pets_rounded),
                              ),
                              title: Text(pet.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 19,
                                      color: ink)),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Text(
                                    '${pet.species}\nTutor: ${pet.tutor}',
                                    style: const TextStyle(height: 1.5)),
                              ),
                              isThreeLine: true,
                              onTap: () => _openForm(pet: pet),
                              trailing: IconButton(
                                tooltip: 'Excluir ${pet.name}',
                                onPressed: () => _delete(pet),
                                icon: const Icon(Icons.delete_outline_rounded,
                                    color: Color(0xFF93645D)),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _openForm(),
          backgroundColor: teal,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Cadastrar animal'),
        ),
      );

  Widget _header() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.pets_rounded, color: teal, size: 30),
              SizedBox(width: 10),
              Expanded(
                  child: Text('pata & companhia',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: ink,
                          letterSpacing: -0.6))),
            ],
          ),
          const SizedBox(height: 28),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
                color: ink, borderRadius: BorderRadius.circular(26)),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CUIDADO EM CADA CADASTRO',
                    style: TextStyle(
                        color: Color(0xFFBBDCAB),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.6)),
                SizedBox(height: 12),
                Text('Pequenas patas.\nGrandes companheiros.',
                    style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.w700,
                        height: 1.15,
                        letterSpacing: -0.7,
                        color: Colors.white)),
                SizedBox(height: 14),
                Text('Todos os seus amigos em um só lugar.',
                    style: TextStyle(color: Color(0xFFD1E3D9), height: 1.5)),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              const Expanded(
                  child: Text('Nossos animais',
                      style: TextStyle(
                          color: ink,
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5))),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                    color: const Color(0xFFE7EEDD),
                    borderRadius: BorderRadius.circular(20)),
                child: Text('${_pets.length}',
                    style: const TextStyle(
                        color: ink, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text('Toque em um cadastro para editar.',
              style: TextStyle(color: Color(0xFF65736A))),
        ],
      );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(32, 32, 32, 110),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: const BoxDecoration(
                  color: Color(0xFFE7EEDD), shape: BoxShape.circle),
              child: const Icon(Icons.pets_rounded, size: 45, color: teal),
            ),
            const SizedBox(height: 20),
            const Text('Uma nova amizade começa aqui',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20, color: ink, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            const Text(
                'Cadastre o primeiro animal e mantenha\nseus dados sempre por perto.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF65736A), height: 1.6)),
          ],
        ),
      );
}
