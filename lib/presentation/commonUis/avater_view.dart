import 'package:flutter/cupertino.dart';
import 'package:raiseit/core/extension/them_extension.dart';

class Avatar extends StatelessWidget {
  final String name;
  final String profileImageUrl;

  const Avatar({super.key, required this.name, this.profileImageUrl = ''});

  @override
  Widget build(BuildContext context) {
    final bool hasImage = profileImageUrl.isNotEmpty;

    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: ClipOval(
        child: hasImage
            ? Image.network(
                profileImageUrl,
                width: 36,
                height: 36,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _Initials(
                  initials: _getInitials(name),
                ),
                loadingBuilder: (_, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return _Initials(initials:  _getInitials(name));
                },
              )
            : _Initials(initials:  _getInitials(name)),
      ),
    );
  }


}

String _getInitials(String name) {
  return name
      .split(' ')
      .map((e) => e.isNotEmpty ? e[0] : '')
      .take(2)
      .join()
      .toUpperCase();
}

class _Initials extends StatelessWidget {
  final String initials;

  const _Initials({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Text(
      initials,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onPrimary,
      ),
    );
  }
}
