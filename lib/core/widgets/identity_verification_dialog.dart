import 'package:flutter/material.dart';

Future<({bool idVerified, bool nameMatches})?> showIdentityVerificationDialog(
  BuildContext context, {
  required List<String> passengerNames,
}) {
  return showDialog<({bool idVerified, bool nameMatches})>(
    context: context,
    builder: (_) => _IdentityVerificationDialog(
      passengerNames: passengerNames,
    ),
  );
}

class _IdentityVerificationDialog extends StatefulWidget {
  final List<String> passengerNames;

  const _IdentityVerificationDialog({required this.passengerNames});

  @override
  State<_IdentityVerificationDialog> createState() =>
      _IdentityVerificationDialogState();
}

class _IdentityVerificationDialogState
    extends State<_IdentityVerificationDialog> {
  bool _idVerified = false;
  bool _nameMatches = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تأكيد بيانات الراكب'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final name in widget.passengerNames)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(name),
              ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _idVerified,
              title: const Text('تم فحص مستند إثبات الهوية'),
              onChanged: (value) =>
                  setState(() => _idVerified = value ?? false),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _nameMatches,
              title: const Text('الاسم مطابق للتذكرة'),
              onChanged: (value) =>
                  setState(() => _nameMatches = value ?? false),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _idVerified && _nameMatches
              ? () => Navigator.pop(
                    context,
                    (idVerified: _idVerified, nameMatches: _nameMatches),
                  )
              : null,
          child: const Text('تأكيد'),
        ),
      ],
    );
  }
}
