import 'package:flutter/material.dart';

class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              children: [
                Text(
                  'Coaching Plans xxxxxxx',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                Center(
                  child: Wrap(
                    spacing: 30,
                    runSpacing: 30,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildPlanCard(
                        context,
                        title: 'Starter',
                        price: '2000',
                        features: [
                          'Basic Git Repo',
                          'Weekly Review',
                          'Chat Support',
                          'Milestones: 5 (200 - 500 payouts for each milestone solved)',
                          'Mode: Online',
                          'Paid 1-on-1 Mentorship',
                        ],
                      ),
                      _buildPlanCard(
                        context,
                        title: 'Most Subscribed',
                        price: '6000',
                        features: [
                          'Basic Git Repo',
                          'Weekly Review',
                          'Chat Support',
                          'Milestones: 10 (500 - 1000 payouts for each milestone solved)',
                          'Mode: Online',
                          'Paid 1-on-1 Mentorship',
                        ],
                      ),
                      _buildPlanCard(
                        context,
                        title: 'Most Recommended',
                        price: '10000',
                        features: [
                          'Github Pro Repo',
                          'Weekly Review',
                          'Chat Support',
                          'Enterprise Copilot',
                          'Milestones: Unlimited (500 - 2000 payouts for each milestone solved)',
                          'Mode: Online',
                          'Paid 1-on-1 Mentorship',
                        ],
                      ),
                      _buildPlanCard(
                        context,
                        title: 'Premium',
                        price: '15000',
                        features: [
                          'Github Pro Repo',
                          'Weekly Review',
                          'Chat Support',
                          'Milestones: Unlimited (500 - 2000 payouts for each milestone solved)',
                          'Coworking Space Access',
                          'Mode: Offline',
                          'Free 1-on-1 Mentorship (Twice/Month)',
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context, {
    required String title,
    required String price,
    required List<String> features,
  }) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Color(0xFF003459), width: 2),
      ),
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003459),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              '₹$price / month',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003459),
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 30),
            ...features.map(
              (feature) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFF003459),
                      size: 20,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        feature,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF003459),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 193, 2, 2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              child: const Text('Choose Plan'),
            ),
          ],
        ),
      ),
    );
  }
}
