import 'package:flutter/material.dart';
import 'form_page.dart';
import 'api_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  Widget buildMenu({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Widget page,
    required List<Color> colors,
    required int delay,
  }) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 700 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 60 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            PageRouteBuilder(
              transitionDuration:
                  const Duration(milliseconds: 800),
              pageBuilder: (_, animation, __) {
                return FadeTransition(
                  opacity: animation,
                  child: page,
                );
              },
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 25),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(35),
            gradient: LinearGradient(colors: colors),
            boxShadow: [
              BoxShadow(
                color: colors.first.withAlpha(80),
                blurRadius: 25,
                offset: const Offset(0, 12),
              )
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(40),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 36,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    )
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget feature({
    required IconData icon,
    required String text,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(30),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(
                    const Color(0xff0F172A),
                    const Color(0xff312E81),
                    controller.value,
                  )!,
                  Color.lerp(
                    const Color(0xff4F46E5),
                    const Color(0xff9333EA),
                    controller.value,
                  )!,
                ],
              ),
            ),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const SizedBox(height: 10),

                  const Text(
                    'Smart Dashboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Professional Mobile Application UI',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(20),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withAlpha(30),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                      children: [
                        feature(
                          icon: Icons.navigation,
                          text: 'Navigator',
                        ),
                        feature(
                          icon: Icons.edit_note,
                          text: 'Form',
                        ),
                        feature(
                          icon: Icons.api,
                          text: 'API',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  buildMenu(
                    context: context,
                    title: 'Interactive Smart Form',
                    subtitle:
                        'Form input pengguna dengan validasi dan animasi modern.',
                    icon: Icons.person,
                    page: const FormPage(),
                    colors: const [
                      Color(0xff4F46E5),
                      Color(0xff6366F1),
                    ],
                    delay: 100,
                  ),

                  buildMenu(
                    context: context,
                    title: 'Realtime API Data',
                    subtitle:
                        'Menampilkan data internet menggunakan FutureBuilder.',
                    icon: Icons.cloud,
                    page: const ApiPage(),
                    colors: const [
                      Color(0xff9333EA),
                      Color(0xff7E22CE),
                    ],
                    delay: 300,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}