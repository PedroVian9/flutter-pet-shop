import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../models/pet.dart';

class PetFormScreen extends StatefulWidget {
  const PetFormScreen({super.key, this.pet});

  final Pet? pet;

  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.pet?.name);
  late final _species = TextEditingController(text: widget.pet?.species);
  late final _tutor = TextEditingController(text: widget.pet?.tutor);

  @override
  void dispose() {
    _name.dispose();
    _species.dispose();
    _tutor.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
        context,
        Pet(
            name: _name.text.trim(),
            species: _species.text.trim(),
            tutor: _tutor.text.trim()));
  }

  Widget _field(String label, String hint, IconData icon,
          TextEditingController controller,
          {bool last = false}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: TextFormField(
          controller: controller,
          textCapitalization: TextCapitalization.words,
          textInputAction: last ? TextInputAction.done : TextInputAction.next,
          onFieldSubmitted: last ? (_) => _save() : null,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
              labelText: label,
              hintText: hint,
              prefixIcon: Icon(icon, color: teal)),
          validator: (value) => value == null || value.trim().isEmpty
              ? 'Informe ${label.toLowerCase()}.'
              : null,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final editing = widget.pet != null;
    return Scaffold(
      appBar: AppBar(
          title: Text(editing ? 'Editar cadastro' : 'Novo cadastro',
              style:
                  const TextStyle(fontSize: 19, fontWeight: FontWeight.w600))),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 32),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            color: const Color(0xFFE7EEDD),
                            borderRadius: BorderRadius.circular(20)),
                        child: const Icon(Icons.pets_rounded,
                            size: 34, color: teal),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(editing ? 'Um cuidado a mais.' : 'Vamos nos conhecer?',
                        style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: ink,
                            letterSpacing: -0.8)),
                    const SizedBox(height: 10),
                    Text(
                        editing
                            ? 'Atualize os dados do seu companheiro.'
                            : 'Preencha os dados do novo companheiro.',
                        style: const TextStyle(
                            color: Color(0xFF65736A),
                            fontSize: 16,
                            height: 1.5)),
                    const SizedBox(height: 12),
                    const Text('Todos os campos são obrigatórios.',
                        style:
                            TextStyle(color: Color(0xFF65736A), fontSize: 13)),
                    const SizedBox(height: 32),
                    _field('Nome do animal', 'Ex.: Bidu', Icons.pets_outlined,
                        _name),
                    _field('Espécie', 'Ex.: Cão', Icons.category_outlined,
                        _species),
                    _field('Tutor', 'Ex.: Ana', Icons.person_outline_rounded,
                        _tutor,
                        last: true),
                    const SizedBox(height: 4),
                    FilledButton.icon(
                        onPressed: _save,
                        icon: const Icon(Icons.check_rounded),
                        label: Text(
                            editing ? 'Salvar alterações' : 'Salvar cadastro')),
                    const SizedBox(height: 12),
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar')),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
