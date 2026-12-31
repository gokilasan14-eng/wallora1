import 'package:material_ui/material_ui.dart';

import '../models/art_request.dart';
import '../models/user_role.dart';
import '../services/request_service.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class RequestManagementScreen extends StatelessWidget {
  const RequestManagementScreen({super.key});

  Color _statusColor(String status) {
    switch (status) {
      case 'Approved':
        return const Color(0xFF2E9B7A);
      case 'Completed':
        return const Color(0xFF4FA8D8);
      case 'Rejected':
        return const Color(0xFFE06A6A);
      default:
        return const Color(0xFFF0A04B);
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'Approved':
        return const Color(0xFFEAF8F1);
      case 'Completed':
        return AppColors.blueSoft;
      case 'Rejected':
        return const Color(0xFFFDECEC);
      default:
        return const Color(0xFFFFF4E8);
    }
  }

  Future<void> _updateStatus(BuildContext context, ArtRequest request) async {
    final role = RoleService.instance.role.value;
    if (!role.can(AppPermission.manageActivities) && !role.can(AppPermission.manageWalls)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Only admins can review requests.'), behavior: SnackBarBehavior.floating));
      return;
    }

    final statuses = ['Pending', 'Approved', 'Rejected', 'Completed'];
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: AppColors.line, borderRadius: BorderRadius.circular(999)))),
              const SizedBox(height: 20),
              Text('Review request', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 8),
              Text(request.title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
              const SizedBox(height: 16),
              for (final status in statuses)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.circle, size: 14, color: _statusColor(status)),
                  title: Text(status, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: (status == 'Approved' || status == 'Rejected')
                      ? Text(status == 'Approved' ? 'Approve with a reason' : 'Reject with a reason', style: const TextStyle(fontSize: 12))
                      : null,
                  trailing: request.status == status ? const Icon(Icons.check_rounded, color: AppColors.purple) : null,
                  onTap: () => Navigator.of(context).pop(status),
                ),
            ],
          ),
        );
      },
    );

    if (selected == null) return;

    String? reason = request.reviewReason;
    if (selected == 'Approved' || selected == 'Rejected') {
      reason = await _askReason(context, selected, request.reviewReason);
      if (reason == null) return; // cancelled
    }

    RequestService.instance.updateStatus(request.id, selected, reviewReason: reason);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Request ${selected.toLowerCase()}.'), behavior: SnackBarBehavior.floating));
    }
  }

  Future<String?> _askReason(BuildContext context, String action, String? existingReason) async {
    final controller = TextEditingController(text: existingReason ?? '');
    final formKey = GlobalKey<FormState>();
    String? result;

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text('$action request', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  action == 'Approved'
                      ? 'Add a reason or note for approving this request.'
                      : 'Please provide a reason for rejecting this request.',
                  style: const TextStyle(color: AppColors.muted, height: 1.4),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: controller,
                  minLines: 3,
                  maxLines: 4,
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) return 'Reason is required';
                    if (v.length < 5) return 'Please provide a clearer reason';
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Reason',
                    hintText: action == 'Approved' ? 'Why is this request approved?' : 'Why is this request rejected?',
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  result = controller.text.trim();
                  Navigator.of(context).pop();
                }
              },
              child: Text(action),
            ),
          ],
        );
      },
    );

    controller.dispose();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Request Management')),
      body: SafeArea(
        child: ValueListenableBuilder<List<ArtRequest>>(
          valueListenable: RequestService.instance.requests,
          builder: (context, requests, _) {
            if (requests.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 72, height: 72, decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.inbox_outlined, color: AppColors.purple, size: 34)),
                      const SizedBox(height: 16),
                      Text('No requests yet', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                      const SizedBox(height: 6),
                      Text('Submitted art wall requests will appear here.', textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                    ],
                  ),
                ),
              );
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text('All submitted requests', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Review requests and track their current status.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 20),
                for (final request in requests) ...[
                  _RequestCard(
                    request: request,
                    statusColor: _statusColor(request.status),
                    statusBg: _statusBg(request.status),
                    onTap: () => _updateStatus(context, request),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.request, required this.statusColor, required this.statusBg, required this.onTap});

  final ArtRequest request;
  final Color statusColor;
  final Color statusBg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.line)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 48, height: 48, decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(14)), child: Icon(Icons.brush_rounded, color: statusColor)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(request.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
                      const SizedBox(height: 4),
                      Text(request.location, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(999)),
                  child: Text(request.status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(request.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, height: 1.45)),
            if (request.reviewReason != null && request.reviewReason!.trim().isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: statusBg.withOpacity(0.6), borderRadius: BorderRadius.circular(12)),
                child: Text('Reason: ${request.reviewReason}', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.ink, height: 1.4)),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person_outline_rounded, size: 15, color: AppColors.muted),
                const SizedBox(width: 6),
                Expanded(child: Text('By ${request.submittedBy}', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted))),
                const Icon(Icons.image_outlined, size: 15, color: AppColors.purple),
                const SizedBox(width: 4),
                Text('${request.imageNames.length} image${request.imageNames.length == 1 ? '' : 's'}', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.purple, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
