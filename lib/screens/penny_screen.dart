import 'package:flutter/material.dart';
import '../services/penny_service.dart';
import '../utils/app_theme.dart';
import '../localization/app_localizations.dart';

class PennyScreen extends StatefulWidget {
  const PennyScreen({super.key});

  @override
  State<PennyScreen> createState() => _PennyScreenState();
}

class _PennyScreenState extends State<PennyScreen> {
  final List<PennyMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadInitialMessages());
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadInitialMessages() {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _messages
        ..clear()
        ..addAll(PennyService.getInitialMessages(l10n));
    });
  }

  void _handleSend(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final l10n = AppLocalizations.of(context);

    setState(() => _messages.add(PennyMessage(text: trimmed, isUser: true)));
    _controller.clear();
    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() => _messages.add(PennyService.getResponse(trimmed, l10n)));
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 80), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        _buildHeader(l10n),
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length,
            itemBuilder: (context, index) =>
                _buildMessageBubble(_messages[index]),
          ),
        ),
        _buildQuickChips(),
        _buildInputArea(),
        _buildFooter(),
      ],
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppTheme.primaryPurple,
            child: Icon(Icons.support_agent, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.translate('penny'),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const Text(
                  'Personal support based on your logs',
                  style: TextStyle(fontSize: 12, color: AppTheme.textLight),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Refresh context',
            icon: const Icon(Icons.refresh, color: AppTheme.primaryPurple),
            onPressed: _loadInitialMessages,
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(PennyMessage msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        decoration: BoxDecoration(
          color: msg.isUser ? AppTheme.primaryPurple : Colors.white,
          borderRadius: BorderRadius.circular(16).copyWith(
            bottomRight: msg.isUser
                ? const Radius.circular(4)
                : const Radius.circular(16),
            bottomLeft: msg.isUser
                ? const Radius.circular(16)
                : const Radius.circular(4),
          ),
          border: msg.isUser ? null : Border.all(color: AppTheme.lightPurple),
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color: msg.isUser ? Colors.white : AppTheme.textDark,
            height: 1.35,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickChips() {
    final chips = [
      'Sleep',
      'Stress',
      'Food',
      'Pain',
      'Hydration',
      'Medication',
      'Doctor',
    ];
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: chips.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ActionChip(
            avatar: const Icon(
              Icons.auto_awesome,
              size: 16,
              color: AppTheme.primaryPurple,
            ),
            label: Text(chips[index]),
            onPressed: () => _handleSend(chips[index]),
            backgroundColor: AppTheme.lightPurple,
            labelStyle: const TextStyle(color: AppTheme.primaryPurple),
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Ask Penny about your cycle...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                filled: true,
                fillColor: Colors.white,
              ),
              onSubmitted: _handleSend,
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: AppTheme.primaryPurple,
            child: IconButton(
              tooltip: 'Send',
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: () => _handleSend(_controller.text),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(
        'Penny offers support and pattern guidance, not diagnosis.',
        style: TextStyle(fontSize: 10, color: AppTheme.textLight),
      ),
    );
  }
}
