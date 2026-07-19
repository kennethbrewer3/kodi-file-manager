import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../screens/person_profile_screen.dart';
import 'person_avatar.dart';

class CreditTile extends StatelessWidget {
  const CreditTile({super.key, required this.credit});

  final CreditWithPerson credit;

  @override
  Widget build(BuildContext context) {
    final person = credit.person;
    final hasImage = person.localImagePath != null;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: PersonAvatar(
        personId: person.id!,
        hasLocalImage: hasImage,
        radius: 22,
      ),
      title: Text(person.name),
      subtitle: Text(
        [
          credit.credit.role.name,
          if (credit.credit.character != null &&
              credit.credit.character!.isNotEmpty)
            credit.credit.character!,
        ].join(' · '),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => PersonProfileScreen(personId: person.id!),
          ),
        );
      },
    );
  }
}
