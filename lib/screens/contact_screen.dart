import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/contact_map.dart';
import '../models/coffee_product.dart';
import '../models/contact_message.dart';
import '../theme/santorini_theme.dart';

/// Contact & location screen integrating url_launcher (phone, email, maps)
/// and an interactive customer inquiry form.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String _selectedSubject = 'Reservation Inquiry';
  String _preferredReply = 'Email';
  bool _subscribeOffers = false;
  final List<ContactMessage> _sentMessages = <ContactMessage>[];

  static const List<String> _subjects = [
    'Reservation Inquiry',
    'Feedback/Suggestions',
    'Catering Services',
    'Employment Opportunity',
    'Other',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _launchExternal(Uri uri, String failureMessage) async {
    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        _showSnack(failureMessage);
      }
    } catch (_) {
      if (mounted) {
        _showSnack(failureMessage);
      }
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _submitForm() {
    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String phone = _phoneController.text.trim();
    final String message = _messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      _showSnack('Please fill in all required fields.');
      return;
    }
    if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(email)) {
      _showSnack('Please enter a valid email address.');
      return;
    }

    setState(() {
      _sentMessages.insert(
        0,
        ContactMessage(
          fullName: name,
          email: email,
          phone: phone,
          subject: _selectedSubject,
          message: message,
          subscribeToOffers: _subscribeOffers,
          submittedAt: DateTime.now(),
        ),
      );
    });
    _resetForm();
    _showSnack('Thank you for your message! We will get back to you soon.');
  }

  void _resetForm() {
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _messageController.clear();
    setState(() {
      _selectedSubject = _subjects.first;
      _preferredReply = 'Email';
      _subscribeOffers = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        const Text(
          'Contact Us',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: SantoriniTheme.primaryBlue,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "We'd love to hear from you! Reach out with any questions or feedback.",
          style: TextStyle(fontSize: 13.5, color: SantoriniTheme.textMuted),
        ),
        const SizedBox(height: 16),

        // Device & Platform Actions via url_launcher
        Row(
          children: [
            _QuickActionTile(
              icon: Icons.call_rounded,
              label: 'Call Us',
              onTap: () => _launchExternal(
                Uri(scheme: 'tel', path: SantoriniCatalog.shopPhoneRaw),
                'Could not open phone dialer on this device.',
              ),
            ),
            const SizedBox(width: 10),
            _QuickActionTile(
              icon: Icons.email_rounded,
              label: 'Email',
              onTap: () => _launchExternal(
                Uri(
                  scheme: 'mailto',
                  path: SantoriniCatalog.shopEmail,
                  queryParameters: {'subject': 'Santorini Coffee Inquiry'},
                ),
                'Could not open email app on this device.',
              ),
            ),
            const SizedBox(width: 10),
            _QuickActionTile(
              icon: Icons.map_rounded,
              label: 'Directions',
              onTap: () => _launchExternal(
                Uri.parse(SantoriniCatalog.mapsUrl),
                'Could not open maps application.',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        const _InfoCard(
          icon: Icons.location_on_rounded,
          title: 'Address',
          body: SantoriniCatalog.shopAddress,
        ),
        const SizedBox(height: 10),
        const _InfoCard(
          icon: Icons.phone_in_talk_rounded,
          title: 'Phone & Email',
          body:
              'Phone: ${SantoriniCatalog.shopPhone}\nEmail: ${SantoriniCatalog.shopEmail}',
        ),
        const SizedBox(height: 10),
        const _InfoCard(
          icon: Icons.schedule_rounded,
          title: 'Opening Hours',
          body: SantoriniCatalog.shopHours,
        ),
        const SizedBox(height: 16),

        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 14, 16, 10),
                child: Text(
                  'Find Us',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: SantoriniTheme.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(
                height: 280,
                width: double.infinity,
                child: ContactMap(),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => _launchExternal(
                    Uri.parse(SantoriniCatalog.mapsUrl),
                    'Could not open maps application.',
                  ),
                  icon: const Icon(Icons.directions_rounded),
                  label: const Text('Open in Maps'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Send us a Message',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: SantoriniTheme.primaryBlue,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Full Name *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration:
                      const InputDecoration(labelText: 'Email Address *'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Phone Number'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  key: ValueKey<String>(_selectedSubject),
                  initialValue: _selectedSubject,
                  decoration: const InputDecoration(labelText: 'Subject *'),
                  items: _subjects
                      .map(
                        (s) => DropdownMenuItem<String>(
                          value: s,
                          child: Text(s),
                        ),
                      )
                      .toList(),
                  onChanged: (String? value) {
                    if (value != null) {
                      setState(() => _selectedSubject = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                const Text(
                  'Preferred Reply Channel',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: SantoriniTheme.primaryBlue,
                  ),
                ),
                RadioGroup<String>(
                  groupValue: _preferredReply,
                  onChanged: (val) =>
                      setState(() => _preferredReply = val ?? 'Email'),
                  child: const Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          value: 'Email',
                          title: Text('Email', style: TextStyle(fontSize: 14)),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          value: 'Phone',
                          title: Text('Phone', style: TextStyle(fontSize: 14)),
                        ),
                      ),
                    ],
                  ),
                ),
                TextField(
                  controller: _messageController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Your Message *',
                    hintText: 'Please enter your message here...',
                    alignLabelWithHint: true,
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _subscribeOffers,
                  activeColor: SantoriniTheme.primaryBlue,
                  title: const Text(
                    'Notify me about seasonal drinks & open mic nights',
                    style: TextStyle(fontSize: 13),
                  ),
                  onChanged: (bool? val) =>
                      setState(() => _subscribeOffers = val ?? false),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        child: const Text('Send Message'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: _resetForm,
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (_sentMessages.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'Recent Inquiries (${_sentMessages.length})',
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: SantoriniTheme.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          ..._sentMessages.map(
            (msg) => Card(
              child: ListTile(
                leading: const Icon(
                  Icons.mark_email_read_rounded,
                  color: SantoriniTheme.primaryBlue,
                ),
                title: Text('${msg.subject} • ${msg.fullName}'),
                subtitle: Text(msg.message, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: SantoriniTheme.primaryBlue,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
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

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: SantoriniTheme.softTint,
          child: Icon(icon, color: SantoriniTheme.primaryBlue),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: SantoriniTheme.primaryBlue,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(body),
        ),
      ),
    );
  }
}
