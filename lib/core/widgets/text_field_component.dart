import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TextFieldComponent extends StatefulWidget {
  final String hent;
  final TextEditingController controller;
  final String? Function(String?)? validation;
  final bool isPassword;

  const TextFieldComponent({
    required this.hent,
    required this.controller,
    required this.validation,
    this.isPassword = false,
  });

  @override
  State<TextFieldComponent> createState() => _TextFieldComponentState();
}

class _TextFieldComponentState extends State<TextFieldComponent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          obscureText: widget.isPassword
              ? context.watch<AuthCubit>().isSelected
              : false,
          validator: widget.validation,
          controller: widget.controller,
          decoration: InputDecoration(
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        context.read<AuthCubit>().isSel();
                      });
                      

                    },
                    icon: context.read<AuthCubit>().isSelected
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  )
                : null,

            hintText: widget.hent,
            border: OutlineInputBorder(),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
