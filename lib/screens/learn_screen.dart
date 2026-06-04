import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  static const List<_LearnTopic> _topics = [
    _LearnTopic(
      title: 'Irregular Periods',
      summary:
          'Cycles can shift with stress, sleep changes, travel, illness, weight changes, or routine changes.',
      facts: [
        'A single early or late cycle is common for many people.',
        'Tracking dates, flow, pain, and context helps reveal whether a pattern is repeating.',
        'Seek professional guidance if changes feel unusual, severe, or persistent.',
      ],
      myth: 'Myth: Every cycle must arrive exactly every 28 days.',
      fact: 'Fact: Cycle length can vary, and your own baseline matters most.',
    ),
    _LearnTopic(
      title: 'PCOS and PCOD Awareness',
      summary:
          'PCOS/PCOD conversations are about awareness and care support, not self-diagnosis.',
      facts: [
        'Irregular periods can have many possible reasons.',
        'Helpful notes include cycle gaps, acne or hair changes, weight changes, mood, and sleep.',
        'A clinician can interpret symptoms and decide whether tests are needed.',
      ],
      myth: 'Myth: One delayed period means PCOS.',
      fact:
          'Fact: Only a qualified professional can assess PCOS or related concerns.',
    ),
    _LearnTopic(
      title: 'Hormonal Health',
      summary:
          'Hormones can respond to sleep, stress, nutrition, movement, illness, and major life changes.',
      facts: [
        'Patterns are more useful than one isolated day.',
        'Gentle consistency in sleep, meals, and movement can support body awareness.',
        'Severe or sudden symptoms deserve timely care.',
      ],
      myth: 'Myth: Hormonal changes are always a problem.',
      fact:
          'Fact: Hormonal shifts are part of the cycle; repeated disruptive symptoms are worth discussing.',
    ),
    _LearnTopic(
      title: 'Nutrition',
      summary:
          'Food logs can help connect energy, cravings, bloating, and comfort across the cycle.',
      facts: [
        'Iron-rich foods may support energy, especially when fatigue is logged.',
        'Steady meals and hydration can support routine and comfort.',
        'No single food cures cycle concerns.',
      ],
      myth: 'Myth: You need a strict diet for a healthy cycle.',
      fact:
          'Fact: Practical, consistent choices are usually easier to maintain.',
    ),
    _LearnTopic(
      title: 'Stress and Cycles',
      summary:
          'Stress can appear near delayed cycles, low energy, poor sleep, or stronger symptoms for some users.',
      facts: [
        'Log stress level and what changed that day.',
        'Small resets such as breathing, journaling, or a short walk can support emotional safety.',
        'If stress feels overwhelming, reach out to trusted support or a professional.',
      ],
      myth: 'Myth: Stress is just in your head.',
      fact: 'Fact: Stress is a real body signal and deserves care.',
    ),
    _LearnTopic(
      title: 'Sleep and Cycles',
      summary:
          'Sleep patterns can influence mood, energy, cravings, and how symptoms feel.',
      facts: [
        'Track sleep quality rather than chasing perfect numbers.',
        'A regular sleep window can make patterns easier to notice.',
        'Persistent exhaustion is worth discussing with a clinician.',
      ],
      myth: 'Myth: One bad night ruins your cycle.',
      fact: 'Fact: Repeated sleep patterns are more meaningful than one night.',
    ),
    _LearnTopic(
      title: 'Women\'s Wellness',
      summary:
          'Wellness is physical, emotional, social, and practical. Your logs can help you ask better questions.',
      facts: [
        'Your symptoms are valid even when they are hard to explain.',
        'Care summaries help you communicate clearly during appointments.',
        'Naari Cycle supports awareness; it does not diagnose or treat.',
      ],
      myth: 'Myth: You should ignore cycle discomfort.',
      fact:
          'Fact: Tracking discomfort helps you understand what is normal for you and what needs support.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeader(),
          const SizedBox(height: 16),
          ..._topics.map(_topicCard),
          const SizedBox(height: 24),
          const Text(
            'Educational content is for awareness and preparation. It is not a diagnosis, treatment plan, or replacement for professional medical advice.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppTheme.textLight),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryPurple,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.menu_book_outlined, color: Colors.white, size: 36),
          SizedBox(height: 12),
          Text(
            'Awareness Center',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Short reads for menstrual intelligence, wellness, and informed care conversations.',
            style: TextStyle(color: Colors.white70, height: 1.35),
          ),
        ],
      ),
    );
  }

  Widget _topicCard(_LearnTopic topic) {
    return Card(
      child: ExpansionTile(
        leading: const Icon(
          Icons.health_and_safety_outlined,
          color: AppTheme.primaryPurple,
        ),
        title: Text(
          topic.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(topic.summary),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          ...topic.facts.map(
            (fact) => Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: AppTheme.primaryPurple,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(fact)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _mythFact(topic.myth, topic.fact),
        ],
      ),
    );
  }

  Widget _mythFact(String myth, String fact) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.lightPurple.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(myth, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(fact),
        ],
      ),
    );
  }
}

class _LearnTopic {
  final String title;
  final String summary;
  final List<String> facts;
  final String myth;
  final String fact;

  const _LearnTopic({
    required this.title,
    required this.summary,
    required this.facts,
    required this.myth,
    required this.fact,
  });
}
