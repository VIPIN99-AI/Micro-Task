import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _whoItsForKey = GlobalKey();
  final GlobalKey _exampleTaskKey = GlobalKey();

  void _scrollToHowItWorks() {
    final context = _howItWorksKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        alignment: 0.0, // Align top of section with top of screen
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeInOutQuart,
      );
    }
  }

  void _scrollToWhoItsFor() {
    final context = _whoItsForKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        alignment: 0.0, // Align top of section with top of screen
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeInOutQuart,
      );
    }
  }

  void _scrollToExampleTask() {
    final context = _exampleTaskKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        alignment: 0.0, // Align top of section with top of screen
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeInOutQuart,
      );
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOutQuart,
    );
  }

  Widget _buildPrimaryCTA({required VoidCallback onPressed}) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF26A69A), Color(0xFF00B8D4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              'Become a Contributor',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryCTA({required VoidCallback onPressed}) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: const Color(0xFFF4F7F9),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text(
        'Post a Project',
        style: TextStyle(
          color: Color(0xFF1A1C1E),
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 1200;
    final isMobile = screenWidth < 900;
    final appBarPadding = (isWideScreen && !isMobile) ? 200.0 : 0.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      drawer: isMobile
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF26A69A), Color(0xFF00B8D4)],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.layers,
                            color: Color(0xFF26A69A),
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'MicroTask',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: const Text('How It Works'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToHowItWorks();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.people_outline),
                    title: const Text("Who It's For"),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToWhoItsFor();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.assignment_outlined),
                    title: const Text('Example Task'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToExampleTask();
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.login),
                    title: const Text('Log In'),
                    onTap: () {
                      Navigator.pop(context);
                      context.go('/signin');
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF26A69A), Color(0xFF00B8D4)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: isMobile
            ? Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu, color: Color(0xFF1A1C1E)),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              )
            : null,
        title: Row(
          children: [
            InkWell(
              onTap: _scrollToTop,
              borderRadius: BorderRadius.circular(10),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF26A69A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.layers,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'MicroTask',
                    style: TextStyle(
                      color: Color(0xFF1A1C1E),
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
            if (!isMobile) ...[
              const Spacer(),
              // Navigation Links
              TextButton(
                onPressed: _scrollToHowItWorks,
                child: const Text(
                  'How It Works',
                  style: TextStyle(color: Color(0xFF70777F), fontSize: 15),
                ),
              ),
              const SizedBox(width: 15),
              TextButton(
                onPressed: _scrollToWhoItsFor,
                child: const Text(
                  "Who It's For",
                  style: TextStyle(color: Color(0xFF70777F), fontSize: 15),
                ),
              ),
              const SizedBox(width: 15),
              TextButton(
                onPressed: _scrollToExampleTask,
                child: const Text(
                  'Example Task',
                  style: TextStyle(color: Color(0xFF70777F), fontSize: 15),
                ),
              ),
              const Spacer(),
            ],
          ],
        ),
        actions: !isMobile
            ? [
                // Log In Button
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: TextButton(
                    onPressed: () => context.go('/signin'),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFF4F7F9),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        color: Color(0xFF1A1C1E),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Get Started Button
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF26A69A), Color(0xFF00B8D4)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: appBarPadding),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(
                      Icons.auto_awesome,
                      color: Color(0xFF26A69A),
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'The Future of Collaborative Work',
                      style: TextStyle(
                        color: Color(0xFF26A69A),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // Main Headline
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: isMobile ? 40 : 64,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A1C1E),
                    height: 1.1,
                  ),
                  children: [
                    const TextSpan(text: 'Break Big Projects into\n'),
                    TextSpan(
                      text: 'Paid Micro Tasks',
                      style: const TextStyle(color: Color(0xFF26A69A)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Description
              Container(
                constraints: const BoxConstraints(maxWidth: 800),
                child: const Text(
                  'Convert complex, overwhelming projects into small, clearly defined,\nindependently executable tasks with fixed payouts. Work smarter, get paid\nfaster.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFF70777F),
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 50),
              // CTA Buttons
              isMobile
                  ? Column(
                      children: [
                        _buildPrimaryCTA(onPressed: _scrollToWhoItsFor),
                        const SizedBox(height: 16),
                        _buildSecondaryCTA(onPressed: _scrollToHowItWorks),
                      ],
                    )
                  : IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildPrimaryCTA(onPressed: _scrollToWhoItsFor),
                          const SizedBox(width: 16),
                          _buildSecondaryCTA(onPressed: _scrollToHowItWorks),
                        ],
                      ),
                    ),
              const SizedBox(height: 60),
              // Feature Dots
              Wrap(
                spacing: 30,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  _buildFeatureDot('Fixed Payouts'),
                  _buildFeatureDot('No Unpaid Work'),
                  _buildFeatureDot('Clear Deliverables'),
                ],
              ),
              const SizedBox(height: 160),
              _buildChallengeSection(isMobile),
              const SizedBox(height: 160),
              _buildSolutionSection(isMobile),
              const SizedBox(height: 160),
              _buildHowItWorksSection(isMobile),
              const SizedBox(height: 160),
              _buildTrustModelSection(isMobile),
              const SizedBox(height: 160),
              _buildWhoItsForSection(isMobile),
              const SizedBox(height: 160),
              _buildExampleTaskSection(isMobile),
              const SizedBox(height: 160),
              _buildFinalCTASection(isMobile),
              const SizedBox(height: 160),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFinalCTASection(bool isMobile) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 1200),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF26A69A), Color(0xFF00ACC1), Color(0xFF00B8D4)],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF26A69A).withOpacity(0.3),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        children: [
          // Subtle Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.auto_awesome, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text(
                  'Start building today',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          // Main Title
          Text(
            'Ready to Transform How You Work?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 36 : 56,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 32),
          // Description
          Container(
            constraints: const BoxConstraints(maxWidth: 700),
            child: const Text(
              'Join thousands of contributors earning through micro-tasks, or break down your next big project into manageable pieces.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                height: 1.6,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 60),
          // CTA Buttons Row
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              // Contributor Button
              ElevatedButton(
                onPressed: _scrollToWhoItsFor,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF26A69A),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Start as Contributor',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
              // Post Project Button
              OutlinedButton(
                onPressed: _scrollToHowItWorks,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 24,
                  ),
                  side: BorderSide(
                    color: Colors.white.withOpacity(0.5),
                    width: 2,
                  ),
                  backgroundColor: Colors.white.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Break Your Project into Tasks',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrustModelSection(bool isMobile) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 1200),
      margin: EdgeInsets.symmetric(vertical: isMobile ? 20 : 40),
      padding: EdgeInsets.all(isMobile ? 24 : 80),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFEDF2F7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'FAIR & TRANSPARENT',
            style: TextStyle(
              color: Color(0xFF26A69A),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Task Value & Trust Model',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1C1E),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: const Text(
              'We believe in fair compensation and transparent expectations. Our model ensures contributors are always paid for their approved work.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF70777F),
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 80),
          isMobile
              ? Column(
                  children: [
                    _buildTrustItem(
                      icon: Icons.shield_outlined,
                      title: 'Fixed Task Values',
                      description:
                          'Every task has a predetermined payout. No bidding wars, no rate negotiations.',
                    ),
                    const SizedBox(height: 40),
                    _buildTrustItem(
                      icon: Icons.verified_user_outlined,
                      title: 'No Speculative Work',
                      description:
                          'You only work on tasks with guaranteed payment upon approval.',
                    ),
                    const SizedBox(height: 40),
                    _buildTrustItem(
                      icon: Icons.access_time,
                      title: 'Clear Milestones',
                      description:
                          'Each task has defined deliverables and objective review criteria.',
                    ),
                    const SizedBox(height: 40),
                    _buildTrustItem(
                      icon: Icons.trending_up,
                      title: 'Build Your Reputation',
                      description:
                          'Completed tasks add to your verifiable work history and unlock better opportunities.',
                    ),
                  ],
                )
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTrustItem(
                        icon: Icons.shield_outlined,
                        title: 'Fixed Task Values',
                        description:
                            'Every task has a predetermined payout. No bidding wars, no rate negotiations.',
                      ),
                      const SizedBox(width: 40),
                      _buildTrustItem(
                        icon: Icons.verified_user_outlined,
                        title: 'No Speculative Work',
                        description:
                            'You only work on tasks with guaranteed payment upon approval.',
                      ),
                      const SizedBox(width: 40),
                      _buildTrustItem(
                        icon: Icons.access_time,
                        title: 'Clear Milestones',
                        description:
                            'Each task has defined deliverables and objective review criteria.',
                      ),
                      const SizedBox(width: 40),
                      _buildTrustItem(
                        icon: Icons.trending_up,
                        title: 'Build Your Reputation',
                        description:
                            'Completed tasks add to your verifiable work history and unlock better opportunities.',
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildTrustItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return SizedBox(
      width: 220,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2F1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF26A69A), size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF70777F),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExampleTaskSection(bool isMobile) {
    return Container(
      key: _exampleTaskKey,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      child: Column(
        children: [
          const Text(
            'SEE IT IN ACTION',
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Example Micro-Task',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1C1E),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Here's what a real task looks like on our platform. Clear, actionable, and fairly priced.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF70777F),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 60),
          _buildTaskCard(isMobile),
        ],
      ),
    );
  }

  Widget _buildTaskCard(bool isMobile) {
    return Container(
      width: isMobile ? double.infinity : 800,
      constraints: isMobile ? const BoxConstraints(maxWidth: 500) : null,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Styled Header with Orange Border
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.orange.shade700, width: 3),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.local_offer_outlined,
                          size: 16,
                          color: Colors.blueGrey.shade400,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Frontend Development',
                          style: TextStyle(
                            color: Colors.blueGrey.shade400,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Text(
                        '₹ 500',
                        style: TextStyle(
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Build Flutter Landing Page',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1C1E),
                  ),
                ),
              ],
            ),
          ),
          // Task Details
          Padding(
            padding: EdgeInsets.all(isMobile ? 24 : 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isMobile)
                  Column(
                    children: [
                      _buildTaskMetadata(
                        icon: Icons.access_time_outlined,
                        label: 'Duration',
                        value: '3 Days',
                        isExpanded: false,
                      ),
                      const SizedBox(height: 16),
                      _buildTaskMetadata(
                        icon: Icons.code_off_outlined,
                        label: 'Deliverable',
                        value: 'Flutter PR (UI only)',
                        isExpanded: false,
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      _buildTaskMetadata(
                        icon: Icons.access_time_outlined,
                        label: 'Duration',
                        value: '3 Days',
                      ),
                      const SizedBox(width: 24),
                      _buildTaskMetadata(
                        icon: Icons.code_off_outlined,
                        label: 'Deliverable',
                        value: 'Flutter PR (UI only)',
                      ),
                    ],
                  ),
                const SizedBox(height: 40),
                const Text(
                  'Task Description',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1C1E),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Create a responsive landing page using Flutter Web. The page should include a hero section, feature cards, and a call-to-action button. Design files will be provided.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF70777F),
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Review Criteria',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1C1E),
                  ),
                ),
                const SizedBox(height: 20),
                _buildReviewItem('Clean, well-structured Flutter code'),
                _buildReviewItem('Responsive across desktop and mobile'),
                _buildReviewItem('Matches provided design specs'),
                _buildReviewItem('All widgets properly documented'),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange.shade800,
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Claim This Task',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskMetadata({
    required IconData icon,
    required String label,
    required String value,
    bool isExpanded = true,
  }) {
    final content = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF70777F), size: 20),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Color(0xFF70777F), fontSize: 13),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF1A1C1E),
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return isExpanded ? Expanded(child: content) : content;
  }

  Widget _buildReviewItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: Color(0xFF26A69A),
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(color: Color(0xFF1A1C1E), fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildWhoItsForSection(bool isMobile) {
    return Container(
      key: _whoItsForKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 12 : 20,
      ),
      child: Column(
        children: [
          const Text(
            'BUILT FOR EVERYONE',
            style: TextStyle(
              color: Color(0xFF26A69A),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Who Is This For?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: const Text(
              "Whether you're contributing skills or breaking down projects, our platform is designed for makers who value clarity and fairness.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF70777F),
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 60),
          _buildAudienceGrid(),
        ],
      ),
    );
  }

  Widget _buildAudienceGrid() {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: WrapAlignment.center,
      children: [
        _buildAudienceCard(
          icon: Icons.code,
          title: 'Developers',
          description:
              'Pick up coding tasks that match your stack. Ship features, fix bugs, write tests—get paid per task.',
        ),
        _buildAudienceCard(
          icon: Icons.palette_outlined,
          title: 'Designers',
          description:
              'Create UI components, icons, or full designs. Clear briefs, fixed pay, no scope creep.',
        ),
        _buildAudienceCard(
          icon: Icons.menu_book_outlined,
          title: 'Researchers',
          description:
              'Help with data collection, analysis, or literature reviews. Contribute to meaningful projects.',
        ),
        _buildAudienceCard(
          icon: Icons.school_outlined,
          title: 'Students',
          description:
              'Build real-world experience while earning. Perfect for learning and portfolio building.',
        ),
        _buildAudienceCard(
          icon: Icons.rocket_launch_outlined,
          title: 'Startup Founders',
          description:
              'Validate ideas faster by breaking them into testable micro-tasks. Reduce risk, move quickly.',
        ),
        _buildAudienceCard(
          icon: Icons.terminal_outlined,
          title: 'Open Source Maintainers',
          description:
              'Fund your project sustainably. Break down feature requests into sponsored tasks.',
        ),
      ],
    );
  }

  Widget _buildAudienceCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F7F9), // Light gray shade requested
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDF2F7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2F1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF26A69A), size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF70777F),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowItWorksSection(bool isMobile) {
    return Container(
      key: _howItWorksKey,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 12 : 20,
      ),
      child: Column(
        children: [
          const Text(
            'SIMPLE PROCESS',
            style: TextStyle(
              color: Color(0xFF26A69A),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'How It Works',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'From project submission to payment, everything is designed for clarity and speed.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF70777F),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 80),
          isMobile
              ? Column(
                  children: [
                    _buildStepItem(
                      number: '01',
                      icon: Icons.description_outlined,
                      title: 'Submit Your Goal',
                      description:
                          'Project owners describe their large project or goal. It could be an app, a research paper, or a marketing campaign.',
                      showConnector: false,
                      isMobile: true,
                    ),
                    const SizedBox(height: 20),
                    _buildStepItem(
                      number: '02',
                      icon: Icons.layers_outlined,
                      title: 'We Break It Down',
                      description:
                          'Our platform converts your goal into small, atomic micro-tasks with clear deliverables and fixed payouts.',
                      showConnector: false,
                      isMobile: true,
                    ),
                    const SizedBox(height: 20),
                    _buildStepItem(
                      number: '03',
                      icon: Icons.person_search_outlined,
                      title: 'Contributors Pick Tasks',
                      description:
                          'Qualified contributors browse available tasks and pick ones that match their skills and availability.',
                      showConnector: false,
                      isMobile: true,
                    ),
                    const SizedBox(height: 20),
                    _buildStepItem(
                      number: '04',
                      icon: Icons.credit_card_outlined,
                      title: 'Review & Pay',
                      description:
                          'Completed tasks are reviewed against defined criteria. Approved tasks trigger instant, guaranteed payments.',
                      showConnector: false,
                      isMobile: true,
                    ),
                  ],
                )
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStepItem(
                        number: '01',
                        icon: Icons.description_outlined,
                        title: 'Submit Your Goal',
                        description:
                            'Project owners describe their large project or goal. It could be an app, a research paper, or a marketing campaign.',
                        showConnector: true,
                      ),
                      _buildStepItem(
                        number: '02',
                        icon: Icons.layers_outlined,
                        title: 'We Break It Down',
                        description:
                            'Our platform converts your goal into small, atomic micro-tasks with clear deliverables and fixed payouts.',
                        showConnector: true,
                      ),
                      _buildStepItem(
                        number: '03',
                        icon: Icons.person_search_outlined,
                        title: 'Contributors Pick Tasks',
                        description:
                            'Qualified contributors browse available tasks and pick ones that match their skills and availability.',
                        showConnector: true,
                      ),
                      _buildStepItem(
                        number: '04',
                        icon: Icons.credit_card_outlined,
                        title: 'Review & Pay',
                        description:
                            'Completed tasks are reviewed against defined criteria. Approved tasks trigger instant, guaranteed payments.',
                        showConnector: false,
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildStepItem({
    required String number,
    required IconData icon,
    required String title,
    required String description,
    required bool showConnector,
    bool isMobile = false,
  }) {
    return SizedBox(
      width: isMobile ? double.infinity : 320,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (showConnector && !isMobile)
            Positioned(
              top: 56,
              left: 160,
              right: -160,
              child: Container(height: 2, color: const Color(0xFFEDF2F7)),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F7F9), // Light gray shade
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFEDF2F7)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Color(0xFF26A69A),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        number,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2F1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: const Color(0xFF26A69A), size: 24),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1C1E),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF70777F),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSolutionSection(bool isMobile) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 1200),
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 12 : 20,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSolutionTextContent(isMobile),
                const SizedBox(height: 60),
                _buildSolutionGrid(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: _buildSolutionTextContent(isMobile)),
                const SizedBox(width: 80),
                Expanded(flex: 1, child: _buildSolutionGrid()),
              ],
            ),
    );
  }

  Widget _buildSolutionTextContent(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'THE SOLUTION',
          style: TextStyle(
            color: Color(0xFF26A69A),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Micro-Task\nArchitecture',
          style: TextStyle(
            fontSize: isMobile ? 36 : 56,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1C1E),
            height: 1.1,
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'We transform overwhelming projects into a network of small, atomic tasks. Each task is self-contained, has a fixed value, and can be completed independently by any qualified contributor.',
          style: TextStyle(fontSize: 18, color: Color(0xFF70777F), height: 1.6),
        ),
        const SizedBox(height: 40),
        _buildBulletPoint('Work independently without dependencies'),
        _buildBulletPoint('Get paid immediately upon task approval'),
        _buildBulletPoint('Build a verifiable work history'),
        _buildBulletPoint('Choose tasks that match your skills'),
      ],
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: Color(0xFF26A69A),
            size: 24,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF1A1C1E),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSolutionGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double spacing = 20;
        final double itemWidth = (constraints.maxWidth - spacing) / 2;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            Container(
              width: itemWidth < 250 ? constraints.maxWidth : itemWidth,
              child: _buildSolutionCard(
                icon: Icons.layers_outlined,
                title: 'Atomic Tasks',
                description:
                    'Every project is broken into small, independent units that can be completed in hours, not weeks.',
              ),
            ),
            Container(
              width: itemWidth < 250 ? constraints.maxWidth : itemWidth,
              child: _buildSolutionCard(
                icon: Icons.track_changes_outlined,
                title: 'Clear Deliverables',
                description:
                    'Each task has precisely defined outputs and acceptance criteria—no ambiguity.',
              ),
            ),
            Container(
              width: itemWidth < 250 ? constraints.maxWidth : itemWidth,
              child: _buildSolutionCard(
                icon: Icons.bolt_outlined,
                title: 'Fixed Payouts',
                description:
                    'Know exactly what you\'ll earn before you start. No negotiations, no surprises.',
              ),
            ),
            Container(
              width: itemWidth < 250 ? constraints.maxWidth : itemWidth,
              child: _buildSolutionCard(
                icon: Icons.verified_user_outlined,
                title: 'Objective Reviews',
                description:
                    'Tasks are reviewed against defined criteria. Approval triggers instant payment.',
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSolutionCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F7F9), // Light gray shade
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDF2F7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2F1), // Light teal background
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF26A69A), size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF70777F),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeSection(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 12 : 20,
      ),
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        children: [
          const Text(
            'THE CHALLENGE',
            style: TextStyle(
              color: Color(0xFF26A69A),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Why Large Projects Often Fail',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: const Text(
              "Contributors avoid large projects due to vague task boundaries, uncertain payments, and the risk of unpaid effort. Here's what typically goes wrong.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF70777F),
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 60),
          Center(
            child: isMobile
                ? Column(
                    children: [
                      _buildChallengeCard(
                        icon: Icons.help_outline,
                        title: 'Unclear Scope',
                        description:
                            'Vague requirements lead to endless scope creep and misaligned expectations between project owners and contributors.',
                        isMobile: true,
                      ),
                      const SizedBox(height: 20),
                      _buildChallengeCard(
                        icon: Icons.access_time,
                        title: 'Long Timelines',
                        description:
                            'Large projects drag on for months, losing momentum and leaving contributors burned out before completion.',
                        isMobile: true,
                      ),
                      const SizedBox(height: 20),
                      _buildChallengeCard(
                        icon: Icons.error_outline,
                        title: 'Poor Ownership',
                        description:
                            'No clear accountability when tasks aren\'t well-defined, leading to finger-pointing and stalled progress.',
                        isMobile: true,
                      ),
                      const SizedBox(height: 20),
                      _buildChallengeCard(
                        icon: Icons.account_balance_wallet_outlined,
                        title: 'Delayed Rewards',
                        description:
                            'Contributors invest significant effort upfront with uncertain or postponed payments, discouraging participation.',
                        isMobile: true,
                      ),
                    ],
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildChallengeCard(
                            icon: Icons.help_outline,
                            title: 'Unclear Scope',
                            description:
                                'Vague requirements lead to endless scope creep and misaligned expectations between project owners and contributors.',
                          ),
                          const SizedBox(width: 20),
                          _buildChallengeCard(
                            icon: Icons.access_time,
                            title: 'Long Timelines',
                            description:
                                'Large projects drag on for months, losing momentum and leaving contributors burned out before completion.',
                          ),
                          const SizedBox(width: 20),
                          _buildChallengeCard(
                            icon: Icons.error_outline,
                            title: 'Poor Ownership',
                            description:
                                'No clear accountability when tasks aren\'t well-defined, leading to finger-pointing and stalled progress.',
                          ),
                          const SizedBox(width: 20),
                          _buildChallengeCard(
                            icon: Icons.account_balance_wallet_outlined,
                            title: 'Delayed Rewards',
                            description:
                                'Contributors invest significant effort upfront with uncertain or postponed payments, discouraging participation.',
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeCard({
    required IconData icon,
    required String title,
    required String description,
    bool isMobile = false,
  }) {
    return Container(
      width: isMobile ? double.infinity : 280,
      constraints: isMobile ? const BoxConstraints(maxWidth: 500) : null,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F7F9), // Light gray shade
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEDF2F7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1F2), // Light rose/red background
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFFE11D48), size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1C1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF70777F),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureDot(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFF26A69A),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF70777F),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
