import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 1200;
    final appBarPadding = isWideScreen ? 200.0 : 0.0;

    return Scaffold(
      appBar: AppBar(
        elevation: 4.0,
        titleSpacing: appBarPadding,
        title: Text(
          'Klevercode app',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        backgroundColor: const Color(0xFF003459),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'PROCAMP',
              style: TextStyle(color: Color.fromARGB(255, 15, 14, 14)),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Eligibility',
              
              style: TextStyle(color: Color.fromARGB(255, 16, 16, 16)),
            ),
          ),
          TextButton(
            onPressed: () {
              context.go('/signin');
            },
            child: const Text(
              'Signin',
              style: TextStyle(color: Color.fromARGB(255, 11, 9, 9)),
            ),
          ),
          SizedBox(width: appBarPadding),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 800;
          final content = [
            Expanded(
              flex: isDesktop ? 1 : 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: isDesktop
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  Text(
                    'Learn by example',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: 42),
                    textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Build for the needs',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: 42),
                    textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Earn by solving problems',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: 42),
                    textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: isDesktop ? 0 : 40, width: isDesktop ? 40 : 0),
            Expanded(
              flex: isDesktop ? 1 : 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return SimpleDialog(
                              title: const Text('Choose an option'),
                              children: [
                                SizedBox(
                                  width: 400,
                                  child: Column(
                                    children: [
                                      SimpleDialogOption(
                                        onPressed: () {
                                          context.go('/signin');
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.white,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              3,
                                            ),
                                          ),
                                          child: const Text(
                                            'Get Remote job',
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      SimpleDialogOption(
                                        onPressed: () {
                                          context.go('/plans');
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(16.0),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.white,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              3,
                                            ),
                                          ),
                                          child: const Text(
                                            'Get Coaching',
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      icon: const Icon(
                        Icons.code,
                        color: Color(0xFF003459),
                        size: 32,
                      ),
                      label: const Text('Programmers'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF003459),
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        textStyle: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 350,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.business,
                        color: Color(0xFF003459),
                        size: 32,
                      ),
                      label: const Text('Enterprises'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF003459),
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        textStyle: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ];

          return Padding(
            padding: const EdgeInsets.all(40.0),
            child: isDesktop
                ? Row(children: content)
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: content,
                  ),
          );
        },
      ),
    );
  }
}
