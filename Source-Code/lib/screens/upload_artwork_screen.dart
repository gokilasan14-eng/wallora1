import 'package:material_ui/material_ui.dart';

import '../models/user_role.dart';
import '../services/artwork_service.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class UploadArtworkScreen extends StatefulWidget {
  const UploadArtworkScreen({super.key});

  @override
  State<UploadArtworkScreen> createState() => _UploadArtworkScreenState();
}

class _UploadArtworkScreenState extends State<UploadArtworkScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<String> _images = [];
  final List<String> _categories = const ['Mural', 'Graffiti', 'Street Art', 'Portrait', 'Abstract', 'Community Project', 'Other'];

  String? _selectedCategory;
  bool _submitted = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _required(String? value, String label, {int min = 1}) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return '$label is required';
    if (v.length < min) return '$label is too short';
    return null;
  }

  Future<void> _addImage() async {
    final suggestions = ['artwork-photo.jpg', 'mural-closeup.jpg', 'wall-art.png', 'sketch.jpg', 'final-artwork.jpg'];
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
              Text('Upload artwork image', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 8),
              Text('Add an image name/reference for your artwork (demo attachment).', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
              const SizedBox(height: 16),
              TextField(controller: controller, decoration: const InputDecoration(labelText: 'Image name', prefixIcon: Icon(Icons.image_outlined))),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity, child: FilledButton(onPressed: () => Navigator.of(context).pop(controller.text.trim().isEmpty ? name : controller.text.trim()), child: const Text('Add image'))),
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
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a category.'), behavior: SnackBarBehavior.floating));
      return;
    }
    if (_images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please upload at least one artwork image.'), behavior: SnackBarBehavior.floating));
      return;
    }

    final role = RoleService.instance.role.value;
    if (!role.can(AppPermission.createPosts)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Your role does not have permission to upload artwork.'), behavior: SnackBarBehavior.floating));
      return;
    }

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    ArtworkService.instance.addArtwork(
      title: _titleController.text.trim(),
      category: _selectedCategory!,
      description: _descriptionController.text.trim(),
      imageNames: _images,
      artistName: role.label,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Artwork uploaded successfully.'), behavior: SnackBarBehavior.floating));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final role = RoleService.instance.role.value;
    final canUpload = role.can(AppPermission.createPosts);

    return Scaffold(
      appBar: AppBar(title: const Text('Upload Artwork')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Form(
            key: _formKey,
            autovalidateMode: _submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Share your artwork', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Upload your artwork to the Wallora community gallery.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(color: canUpload ? const Color(0xFFF0ECFF) : const Color(0xFFFFF4E8), borderRadius: BorderRadius.circular(14)),
                  child: Row(
                    children: [
                      Icon(canUpload ? Icons.check_circle_outline_rounded : Icons.info_outline_rounded, size: 18, color: canUpload ? AppColors.purple : const Color(0xFFF0A04B)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(canUpload ? 'Signed in as ${role.label} — you can upload artwork.' : 'Your role (${role.label}) cannot upload artwork. Switch to Artist/Admin in Profile.', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.ink))),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(child: Text('Artwork images', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink))),
                    TextButton.icon(onPressed: _addImage, icon: const Icon(Icons.add_photo_alternate_outlined), label: const Text('Add image')),
                  ],
                ),
                const SizedBox(height: 10),
                if (_images.isEmpty)
                  InkWell(
                    onTap: _addImage,
                    borderRadius: BorderRadius.circular(20),
                    child: Ink(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
                      child: const Column(children: [Icon(Icons.cloud_upload_outlined, color: AppColors.purple, size: 32), SizedBox(height: 8), Text('Upload artwork images', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700))]),
                    ),
                  )
                else
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (int i = 0; i < _images.length; i++)
                        _ImageChip(name: _images[i], onRemove: () => setState(() => _images.removeAt(i))),
                      _AddImageTile(onTap: _addImage),
                    ],
                  ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (v) => _required(v, 'Artwork title', min: 3),
                  decoration: const InputDecoration(labelText: 'Artwork title', hintText: 'Give your artwork a title', prefixIcon: Icon(Icons.brush_outlined)),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  items: _categories.map((c) => DropdownMenuItem<String>(value: c, child: Text(c))).toList(),
                  onChanged: (value) => setState(() => _selectedCategory = value),
                  validator: (value) => value == null ? 'Please select a category' : null,
                  decoration: const InputDecoration(labelText: 'Category', prefixIcon: Icon(Icons.category_outlined)),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  minLines: 4,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  validator: (v) => _required(v, 'Description', min: 10),
                  decoration: const InputDecoration(labelText: 'Description', hintText: 'Tell the community about this artwork...', alignLabelWithHint: true, prefixIcon: Padding(padding: EdgeInsets.only(bottom: 64), child: Icon(Icons.notes_rounded))),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _submit,
                    style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: _isLoading
                        ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                        : const Text('Upload Artwork', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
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
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFE6DFFF), Color(0xFFF9E6EF)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(14)),
            child: const Center(child: Icon(Icons.image_rounded, color: AppColors.purple, size: 30)),
          ),
          const SizedBox(height: 10),
          Row(children: [Expanded(child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink))), GestureDetector(onTap: onRemove, child: const Icon(Icons.close_rounded, size: 18, color: AppColors.muted))]),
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
        child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_rounded, color: AppColors.purple), SizedBox(height: 6), Text('Add image', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700, fontSize: 12))]),
      ),
    );
  }
}
