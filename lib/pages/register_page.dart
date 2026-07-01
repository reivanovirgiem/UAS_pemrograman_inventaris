import 'package:flutter/material.dart';

import '../helpers/storage_helper.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmController = TextEditingController();

  bool loading = false;

  bool hidePassword = true;

  bool hideConfirm = true;

  Future<void> register() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    final result =
        await StorageHelper.instance.register(
      nama: namaController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (!result) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Email sudah digunakan",
          ),
        ),
      );

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Registrasi berhasil",
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {

    namaController.dispose();

    emailController.dispose();

    passwordController.dispose();

    confirmController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Registrasi",
        ),
      ),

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

                            radius: 40,

                            backgroundColor:
                                Color(0xff2563EB),

                            child: Icon(
                              Icons.person_add,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        const Center(

                          child: Text(

                            "Buat Akun",

                            style: TextStyle(
                              fontSize: 25,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        TextFormField(

                          controller:
                              namaController,

                          decoration:
                              const InputDecoration(

                            labelText:
                                "Nama Lengkap",

                            prefixIcon:
                                Icon(Icons.person),

                          ),

                          validator: (v) {

                            if (v == null ||
                                v.trim().isEmpty) {

                              return "Nama wajib diisi";

                            }

                            return null;

                          },
                        ),

                        const SizedBox(height: 18),

                        TextFormField(

                          controller:
                              emailController,

                          keyboardType:
                              TextInputType
                                  .emailAddress,

                          decoration:
                              const InputDecoration(

                            labelText: "Email",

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
                                const Icon(Icons.lock),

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

                                    ? Icons.visibility_off

                                    : Icons.visibility,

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

                        const SizedBox(height: 18),
                                                TextFormField(

                          controller: confirmController,

                          obscureText: hideConfirm,

                          decoration: InputDecoration(

                            labelText: "Konfirmasi Password",

                            prefixIcon: const Icon(
                              Icons.lock_outline,
                            ),

                            suffixIcon: IconButton(

                              onPressed: () {

                                setState(() {

                                  hideConfirm = !hideConfirm;

                                });

                              },

                              icon: Icon(

                                hideConfirm

                                    ? Icons.visibility_off

                                    : Icons.visibility,

                              ),

                            ),

                          ),

                          validator: (v) {

                            if (v == null || v.isEmpty) {

                              return "Konfirmasi password wajib diisi";

                            }

                            if (v != passwordController.text) {

                              return "Password tidak sama";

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

                                : register,

                            child: loading

                                ? const SizedBox(

                                    width: 22,

                                    height: 22,

                                    child: CircularProgressIndicator(

                                      color: Colors.white,

                                      strokeWidth: 2,

                                    ),

                                  )

                                : const Text(

                                    "DAFTAR",

                                    style: TextStyle(

                                      fontSize: 16,

                                      fontWeight: FontWeight.bold,

                                    ),

                                  ),

                          ),

                        ),

                        const SizedBox(height: 16),

                        Center(

                          child: TextButton(

                            onPressed: () {

                              Navigator.pop(context);

                            },

                            child: const Text(

                              "Sudah punya akun? Login",

                            ),

                          ),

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