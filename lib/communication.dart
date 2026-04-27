import 'package:flutter/material.dart';

class CommunicationScreen extends StatefulWidget {
  const CommunicationScreen({Key? key}) : super(key: key);

  @override
  State<CommunicationScreen> createState() => _CommunicationScreenState();
}

class _CommunicationScreenState extends State<CommunicationScreen> {
  int? _selectedTemplateIndex; // Use nullable int for no selection
  bool _isPushEnabled = true;
  bool _isSmsEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      // The main body now correctly uses Expanded to fill available space
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCurrentStatus(),
                    const SizedBox(height: 24),
                    _buildQuickTemplates(),
                    const SizedBox(height: 24),
                    _buildNotificationMethods(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // The button is moved here to prevent overflow
      bottomNavigationBar: _buildSendButton(),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.deepPurple),
              onPressed: () {
                // Add navigation logic if needed, e.g., Navigator.pop(context);
              },
            ),
          ),
          const Column(
            children: [
              Text('Citizen Communication', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Water Main Break - Oak St', style: TextStyle(color: Colors.grey)),
            ],
          ),
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.mail_outline, color: Colors.deepPurple),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStatus() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Current Status', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Citizen: John Smith • Reported: 2 hours ago',
                    style: TextStyle(color: Colors.grey.shade600),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusTag('In Progress', Colors.blue.shade100, Colors.blue.shade800),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickTemplates() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Templates', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _buildTemplateCard(
          index: 0,
          title: 'Issue Acknowledged',
          content: 'Thank you for reporting this issue. We have received your request and assigned it to our team for review.',
          tagText: 'Acknowledged',
          tagBgColor: Colors.orange.shade100,
          tagTextColor: Colors.orange.shade800,
        ),
        const SizedBox(height: 12),
        _buildTemplateCard(
          index: 1,
          title: 'Work In Progress',
          content: 'Our team is actively working on resolving this issue. We\'ll keep you updated on our progress.',
          tagText: 'In Progress',
          tagBgColor: Colors.blue.shade100,
          tagTextColor: Colors.blue.shade800,
        ),
        const SizedBox(height: 12),
        _buildTemplateCard(
          index: 2,
          title: 'Issue Resolved',
          content: 'Great news! This issue has been successfully resolved. Thank you for helping make our community better.',
          tagText: 'Resolved',
          tagBgColor: Colors.green.shade100,
          tagTextColor: Colors.green.shade800,
        ),
      ],
    );
  }

  Widget _buildTemplateCard({
    required int index,
    required String title,
    required String content,
    required String tagText,
    required Color tagBgColor,
    required Color tagTextColor,
  }) {
    bool isSelected = _selectedTemplateIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTemplateIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  _buildStatusTag(tagText, tagBgColor, tagTextColor),
                ],
              ),
              const SizedBox(height: 8),
              Text(content, style: TextStyle(color: Colors.grey.shade600)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Notification Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _buildToggleRow(
          icon: Icons.phone_android,
          label: 'Push Notification',
          value: _isPushEnabled,
          onChanged: (val) => setState(() => _isPushEnabled = val),
        ),
        const SizedBox(height: 8),
        _buildToggleRow(
          icon: Icons.sms,
          label: 'SMS Message',
          value: _isSmsEnabled,
          onChanged: (val) => setState(() => _isSmsEnabled = val),
        ),
      ],
    );
  }

  Widget _buildToggleRow({required IconData icon, required String label, required bool value, required ValueChanged<bool> onChanged}) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey.shade600),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            const Spacer(),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.deepPurple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusTag(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  // This widget is now used in the bottomNavigationBar
  Widget _buildSendButton() {
    bool isEnabled = _selectedTemplateIndex != null && (_isPushEnabled || _isSmsEnabled);
    return Padding(
      // Added padding to account for system navigation gestures
      padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, MediaQuery.of(context).padding.bottom + 16.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isEnabled
              ? () {
            // TODO: Add send message logic
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Message sent!'),
                backgroundColor: Colors.green,
              ),
            );
          }
              : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.grey.shade300,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Send Message', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}