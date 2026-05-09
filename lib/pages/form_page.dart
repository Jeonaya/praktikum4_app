import 'package:flutter/material.dart';
import 'detail_page.dart';
import '../services/api_service.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage>
    with SingleTickerProviderStateMixin {

  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final pekerjaanController = TextEditingController();

  bool favorite = false;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  Widget buildInput({
    required String label,
    required IconData icon,
    required TextEditingController controllerText,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: controllerText,
        style: const TextStyle(color: Colors.white),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '$label tidak boleh kosong';
          }
          return null;
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white.withAlpha(20),
          prefixIcon: Icon(icon, color: Colors.white),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: Colors.white,
            title: const Text('Interactive Form'),
          ),
          extendBodyBehindAppBar: true,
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

                  TweenAnimationBuilder(
                    duration: const Duration(milliseconds: 900),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Transform.translate(
                        offset: Offset(0, 50 * (1 - value)),
                        child: Opacity(
                          opacity: value,
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(20),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white.withAlpha(30),
                        ),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [

                            const CircleAvatar(
                              radius: 45,
                              backgroundColor: Colors.white24,
                              child: Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 25),

                            buildInput(
                              label: 'Nama Lengkap',
                              icon: Icons.person_outline,
                              controllerText: namaController,
                            ),

                            buildInput(
                              label: 'Email',
                              icon: Icons.email_outlined,
                              controllerText: emailController,
                            ),

                            buildInput(
                              label: 'Pekerjaan',
                              icon: Icons.work_outline,
                              controllerText: pekerjaanController,
                            ),

                            const SizedBox(height: 10),

                            SizedBox(
                              width: double.infinity,
                              height: 58,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.indigo,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(18),
                                  ),
                                ),
                                onPressed: () async {

                                  if (_formKey.currentState!
                                      .validate()) {

                                    await ApiService.addUser(
                                      nama: namaController.text,
                                      email: emailController.text,
                                      pekerjaan:
                                          pekerjaanController.text,
                                    );

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => DetailPage(
                                          nama:
                                              namaController.text,
                                          email:
                                              emailController.text,
                                          pekerjaan:
                                              pekerjaanController
                                                  .text,
                                        ),
                                      ),
                                    );
                                  }
                                },
                                icon: const Icon(Icons.send),
                                label: const Text(
                                  'Submit Data',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            SizedBox(
                              width: double.infinity,
                              height: 58,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(
                                    color: Colors.white,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(18),
                                  ),
                                ),
                                onPressed: () {
                                  namaController.clear();
                                  emailController.clear();
                                  pekerjaanController.clear();
                                },
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reset Form'),
                              ),
                            ),

                            const SizedBox(height: 20),

                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  favorite = !favorite;
                                });
                              },
                              child: AnimatedContainer(
                                duration:
                                    const Duration(milliseconds: 400),
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: favorite
                                      ? Colors.pink
                                      : Colors.white24,
                                  borderRadius:
                                      BorderRadius.circular(18),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      favorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      favorite
                                          ? 'Favorite Added'
                                          : 'Add Favorite',
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}