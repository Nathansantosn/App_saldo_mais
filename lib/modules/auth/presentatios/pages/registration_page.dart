import 'package:app_saldo_mais/shared/widgets/get_forms_input_decoration.dart';
import 'package:flutter/material.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formkey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final ValueNotifier<bool> _showPassword = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _showConfirmPassword = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cadastre-se")),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(25),
            child: Form(
              key: _formkey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: getFormsInputDecoration("Nome completo"),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _emailController,
                      decoration: getFormsInputDecoration("Email"),
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return "Digite seu email";
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return "Digite um email válido";
                        }
                      },
                    ),
                    SizedBox(height: 20),
                    ValueListenableBuilder(
                      valueListenable: _showPassword,
                      builder: (context, value, child) {
                        return TextFormField(
                          controller: _passwordController,
                          decoration: getFormsInputDecoration(
                            "Senha",
                            suffixIcon: IconButton(
                              onPressed: () {
                                _showPassword.value = !_showPassword.value;
                              },
                              icon: Icon(
                                _showPassword.value
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                          obscureText: !value,
                          validator: (String? value) {
                            if (value == null || value.length < 6) {
                              return "Senha deve ter no minimo 6 caracteres";
                            }
                            return null;
                          },
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    ValueListenableBuilder(
                      valueListenable: _showConfirmPassword,
                      builder: (context, value, child) {
                        return TextFormField(
                          controller: _confirmPasswordController,
                          decoration: getFormsInputDecoration(
                            "Confirme a Senha",
                            suffixIcon: IconButton(
                              onPressed: () {
                                _showConfirmPassword.value =
                                    !_showConfirmPassword.value;
                              },
                              icon: Icon(
                                _showConfirmPassword.value
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                          obscureText: !value,
                          validator: (String? value) {
                            if (_passwordController.text != value ||
                                value == null) {
                              return "Senha tem que ser igual";
                            }
                            return null;
                          },
                        );
                      },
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
}
