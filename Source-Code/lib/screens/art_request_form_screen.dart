import 'package:material_ui/material_ui.dart';

import '../services/request_service.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class ArtRequestFormScreen extends StatefulWidget {
  const ArtRequestFormScreen({super.key});

  @override
  State<ArtRequestFormScreen> createState() => _ArtRequestFormScreenState();
}

class _ArtRequestFormScreenState extends State<ArtRequestFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final List<String> _images = [];
  bool _submitted = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  String? _required(String? value, String label, {int min = 1}) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return '$label is required';
    if (v.length < min) return '$label is too short';
    return null;
  }

  Future<void> _addImage() async {
    final suggestions = [
      'wall-photo.jpg',
      'site-view.jpg',
      'concept-sketch.png',
      'reference-art.jpg',
      'community-space.jpg',
    ];
    final name = suggestions[_images.length % suggestions.length];
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        final controller = TextEditingController(text: name);
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: AppColors.line, borderRadius: BorderRadius.circular(999)))),
              const SizedBox(height: 20),
              Text('Add image', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 8),
              Text('Add an image name or reference for your request (demo attachment).', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'Image name', prefixIcon: Icon(Icons.image_outlined)),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(controller.text.trim().isEmpty ? name : controller.text.trim()),
                  child: const Text('Add image'),
                ),
              ),
            ],
          ),
        );
      },
    );
    if (picked == null || picked.isEmpty) return;
    setState(() => _images.add(picked));
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _submitted = true);
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;
    if (_images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please add at least one image.'), behavior: SnackBarBehavior.floating));
      return;
    }

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    RequestService.instance.addRequest(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      location: _locationController.text.trim(),
      imageNames: _images,
      submittedBy: RoleService.instance.role.value.label,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Art wall request submitted successfully.'), behavior: SnackBarBehavior.floating));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Art Wall Request')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Form(
            key: _formKey,
            autovalidateMode: _submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Submit a request', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Share your art wall idea with the community team for review.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45)),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (v) => _required(v, 'Title', min: 4),
                  decoration: const InputDecoration(labelText: 'Title', hintText: 'e.g. Riverside Mural Proposal', prefixIcon: Icon(Icons.title_rounded)),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  minLines: 4,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (v) => _required(v, 'Description', min: 10),
                  decoration: const InputDecoration(labelText: 'Description', hintText: 'Describe your art wall idea...', alignLabelWithHint: true, prefixIcon: Padding(padding: EdgeInsets.only(bottom: 64), child: Icon(Icons.notes_rounded))),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _locationController,
                  textCapitalization: TextCapitalization.words,
                  validator: (v) => _required(v, 'Location', min: 3),
                  decoration: const InputDecoration(labelText: 'Location', hintText: 'Where is the wall located?', prefixIcon: Icon(Icons.location_on_outlined)),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(child: Text('Images', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink))),
                    TextButton.icon(onPressed: _addImage, icon: const Icon(Icons.add_photo_alternate_outlined), label: const Text('Add image')),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Add photos or sketches to help reviewers understand your idea.', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 12),
                if (_images.isEmpty)
                  InkWell(
                    onTap: _addImage,
                    borderRadius: BorderRadius.circular(20),
                    child: Ink(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
                      child: const Column(
                        children: [
                          Icon(Icons.add_photo_alternate_outlined, color: AppColors.purple, size: 32),
                          SizedBox(height: 8),
                          Text('Add images', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  )
                else
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (int i = 0; i < _images.length; i++) _ImageChip(name: _images[i], onRemove: () => setState(() => _images.removeAt(i))),
                      _AddImageTile(onTap: _addImage),
                    ],
                  ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _submit,
                    style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: _isLoading
                        ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                        : const Text('Submit Request', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ImageChip extends StatelessWidget {
  const _ImageChip({required this.name, required this.onRemove});
  final String name;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 74,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFE6DFFF), Color(0xFFF9E6EF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(child: Icon(Icons.image_rounded, color: AppColors.purple, size: 30)),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink))),
              GestureDetector(onTap: onRemove, child: const Icon(Icons.close_rounded, size: 18, color: AppColors.muted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddImageTile extends StatelessWidget {
  const _AddImageTile({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        width: 150,
        height: 134,
        decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.line)),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, color: AppColors.purple),
            SizedBox(height: 6),
            Text('Add image', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
