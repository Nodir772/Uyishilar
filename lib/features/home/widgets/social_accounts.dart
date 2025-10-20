import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/social_accounts/social_accounts_model.dart';

class SocialIconsRow extends StatelessWidget {
  final List<SocialAccountModel> accounts;

  const SocialIconsRow({super.key, required this.accounts});

  Future<void> _launchUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 0.5,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Ijtimoiy tarmoqlarimiz:",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(accounts.length, (index) {
              final account = accounts[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => _launchUrl(account.link),
                  child: SizedBox(
                    width: 32,
                    height: 32,
                    child: SvgPicture.network(
                      account.icon,
                      placeholderBuilder: (_) =>
                      const CircularProgressIndicator(strokeWidth: 1),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
