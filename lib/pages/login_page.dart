import 'package:flutter/material.dart';

import '../helpers/storage_helper.dart';
import 'dashboard_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool loading = false;

  bool hidePassword = true;

  Future<void> login() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    final user =
        await StorageHelper.instance.login(
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (user == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Email atau Password salah",
          ),
        ),
      );

      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const DashboardPage(),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Center(

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(24),

            child: ConstrainedBox(

              constraints: const BoxConstraints(
                maxWidth: 420,
              ),

              child: Card(

                child: Padding(

                  padding:
                      const EdgeInsets.all(24),

                  child: Form(

                    key: formKey,

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const Center(

                          child: CircleAvatar(

                            radius: 42,

                            backgroundColor:
                                Color(0xff2563EB),

                            child: Icon(
                              Icons.inventory_2,
                              size: 45,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Center(
                          child: Text(
                            "InventoryKU",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Center(
                          child: Text(
                            "Sistem Inventaris Kampus",
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        TextFormField(

                          controller:
                              emailController,

                          keyboardType:
                              TextInputType
                                  .emailAddress,

                          decoration:
                              const InputDecoration(

                            labelText:
                                "Email",

                            prefixIcon:
                                Icon(Icons.email),
                          ),

                          validator: (v) {

                            if (v == null ||
                                v.isEmpty) {
                              return "Email wajib diisi";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        TextFormField(

                          controller:
                              passwordController,

                          obscureText:
                              hidePassword,

                          decoration:
                              InputDecoration(

                            labelText:
                                "Password",

                            prefixIcon:
                                const Icon(
                                    Icons.lock),

                            suffixIcon:
                                IconButton(

                              onPressed: () {

                                setState(() {

                                  hidePassword =
                                      !hidePassword;

                                });

                              },

                              icon: Icon(

                                hidePassword
                                    ? Icons
                                        .visibility_off
                                    : Icons
                                        .visibility,

                              ),
                            ),
                          ),

                          validator: (v) {

                            if (v == null ||
                                v.isEmpty) {

                              return "Password wajib diisi";

                            }

                            if (v.length < 6) {

                              return "Minimal 6 karakter";

                            }

                            return null;

                          },
                        ),

                        const SizedBox(height: 28),
                                                SizedBox(

                          width: double.infinity,

                          height: 55,

                          child: ElevatedButton(

                            onPressed: loading
                                ? null
                                : login,

                            child: loading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child:
                                        CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    "LOGIN",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(

                          mainAxisAlignment:
                              MainAxisAlignment.center,

                          children: [

                            const Text(
                              "Belum punya akun?",
                            ),

                            TextButton(

                              onPressed: () {

                                Navigator.push(

                                  context,

                                  MaterialPageRoute(

                                    builder: (_) =>
                                        const RegisterPage(),

                                  ),

                                );

                              },

                              child: const Text(
                                "Daftar",
                              ),

                            ),

                          ],

                        ),

                      ],

                    ),

                  ),

                ),

              ),

            ),

          ),

        ),

      ),

    );

  }

}