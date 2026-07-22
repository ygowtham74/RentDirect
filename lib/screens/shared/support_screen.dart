import 'package:flutter/material.dart';
import 'package:rent_easy/l10n/app_localizations.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final List<Map<String, String>> _faqs = [
    {
      'question': 'How do I schedule a property visit?',
      'answer': 'To schedule a visit, search for a property on your Tenant Dashboard, open its details page, tap the "Book a Visit" button, select your preferred date and time slot, and submit. The property owner will review and confirm it.'
    },
    {
      'question': 'Is document verification mandatory?',
      'answer': 'Yes, KYC verification is mandatory for signing lease agreements and scheduling visits. This maintains safety and trust within the RentEasy community. Upload your Aadhaar, PAN, or Passport on the KYC Verification screen.'
    },
    {
      'question': 'How does digital lease signing work?',
      'answer': 'Once the tenant applies for a lease, the owner reviews it. Both parties can digitally sign the document directly on the app by typing or drawing their signature. The finalized lease is then stored securely.'
    },
    {
      'question': 'Can I change my role from tenant to owner?',
      'answer': 'Your role is selected at account creation. If you wish to use both roles, we recommend registering two separate accounts with different email addresses for tenants and owners.'
    },
  ];

  final List<Map<String, dynamic>> _chatMessages = [];
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // Pre-populate with bot welcome message
    _chatMessages.add({
      'sender': 'bot',
      'text': 'Hello! Welcome to RentEasy Support. How can I help you today?',
      'time': DateTime.now(),
    });
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _chatMessages.add({
        'sender': 'user',
        'text': text,
        'time': DateTime.now(),
      });
      _isTyping = true;
    });

    _chatController.clear();
    _scrollToBottom();

    // Simulate bot response
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (!mounted) return;

      String botReply = "Thank you for reaching out! A support executive will contact you shortly if you need further assistance.";
      final query = text.toLowerCase();

      if (query.contains('visit') || query.contains('book')) {
        botReply = "To book a visit, click 'Book a Visit' on any property detail page and select your slot.";
      } else if (query.contains('verify') || query.contains('kyc') || query.contains('document')) {
        botReply = "Identity verification is done under Settings > KYC Verification. Simply upload a photo of your ID card.";
      } else if (query.contains('agreement') || query.contains('lease') || query.contains('sign')) {
        botReply = "Rent agreements can be reviewed, signed, and stored digitally under the 'Agreements' tab in your dashboard.";
      } else if (query.contains('owner') || query.contains('list') || query.contains('sell')) {
        botReply = "Owners can list properties by tapping 'Add Property' from their dashboard. Fill out the details and publish!";
      }

      setState(() {
        _chatMessages.add({
          'sender': 'bot',
          'text': botReply,
          'time': DateTime.now(),
        });
        _isTyping = false;
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: theme.colorScheme.surface,
        appBar: AppBar(
          title: Text(l10n.supportTitle),
          bottom: const TabBar(
            tabs: [
              Tab(text: "FAQs & Contact", icon: Icon(Icons.help_center_rounded)),
              Tab(text: "Live Chat", icon: Icon(Icons.chat_bubble_rounded)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: FAQs & Contact Info
            SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Collapsible FAQ list
                  Text(
                    l10n.faqTitle,
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _faqs.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ExpansionTile(
                          title: Text(
                            _faqs[index]['question']!,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Text(
                                _faqs[index]['answer']!,
                                style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),

                  // Contact Us section
                  Text(
                    l10n.contactUs,
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.phone_rounded, color: theme.colorScheme.primary),
                      ),
                      title: const Text("Call Support"),
                      subtitle: const Text("+91 98765 43210 (Mon-Sat, 9AM-6PM)"),
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.email_rounded, color: theme.colorScheme.primary),
                      ),
                      title: const Text("Email Support"),
                      subtitle: const Text("support@renteasy.com"),
                      onTap: () {},
                    ),
                  ),
                ],
              ),
            ),

            // Tab 2: Live Chatbot
            Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey.shade50,
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: _chatMessages.length,
                      itemBuilder: (context, index) {
                        final msg = _chatMessages[index];
                        final isMe = msg['sender'] == 'user';
                        return Align(
                          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width * 0.75,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: isMe
                                  ? theme.colorScheme.primary
                                  : Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(16),
                                topRight: const Radius.circular(16),
                                bottomLeft: Radius.circular(isMe ? 16 : 4),
                                bottomRight: Radius.circular(isMe ? 4 : 16),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.02),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                )
                              ],
                              border: isMe
                                  ? null
                                  : Border.all(color: Colors.grey.shade200),
                            ),
                            child: Text(
                              msg['text'],
                              style: TextStyle(
                                color: isMe ? Colors.white : Colors.black87,
                                fontSize: 14,
                                height: 1.3,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                if (_isTyping)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Support Bot is typing...",
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 10,
                        offset: const Offset(0, -4),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _chatController,
                          decoration: InputDecoration(
                            hintText: l10n.chatInputHint,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: false,
                          ),
                          onSubmitted: _sendMessage,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.send_rounded, color: theme.colorScheme.primary),
                        onPressed: () => _sendMessage(_chatController.text),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
