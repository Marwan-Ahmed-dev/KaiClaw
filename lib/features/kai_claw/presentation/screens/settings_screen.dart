import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kaiclaw/core/constants/app_constants.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final webhookConfigured = AppConstants.isWebhookConfigured;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Webhook Configuration',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    webhookConfigured
                        ? 'Webhook URL is configured at build time (KAIOWA_WEBHOOK_URL).'
                        : 'Webhook URL is not set. Rebuild with --dart-define=KAIOWA_WEBHOOK_URL=<your URL> before chat, commands, uploads, or recordings will work.',
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.link),
                    label: const Text('Open Webhook URL'),
                    onPressed: webhookConfigured
                        ? () async {
                            final url = Uri.parse(AppConstants.webhookUrl.trim());
                            if (await canLaunchUrl(url)) {
                              await launchUrl(url, mode: LaunchMode.externalApplication);
                            } else if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Could not open the configured webhook URL.'),
                                ),
                              );
                            }
                          }
                        : null,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'The webhook URL is provided via --dart-define=KAIOWA_WEBHOOK_URL when you build or run the app. It is not edited in source code.',
                  ),
                ],
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'General Settings',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    title: const Text('Enable Dark Mode (Coming Soon)'),
                    value: false,
                    onChanged: (bool value) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Dark mode feature is not yet implemented.'),
                          ),
                        );
                      }
                    },
                  ),
                  ListTile(
                    title: const Text('About KaiClaw'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      showAboutDialog(
                        context: context,
                        applicationName: 'KaiClaw Control',
                        applicationVersion: '1.0.0',
                        applicationLegalese: '© 2024 KaiClaw Team',
                        children: [
                          const Text(
                            'This application allows you to control the Kaiowa AI assistant via webhooks.',
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}