import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:houseowl/cubits/auth_cubit.dart';
import 'package:houseowl/kitchenowl.dart';

class SetupPage extends StatefulWidget {
  const SetupPage({super.key});

  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  final TextEditingController urlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints.expand(width: 600),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppLocalizations.of(context)!.setupTitle),
                    TextFormField(
                      controller: urlController,
                      autofillHints: const [AutofillHints.url],
                      textInputAction: TextInputAction.go,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      autocorrect: false,
                      keyboardType: TextInputType.url,
                      onFieldSubmitted: (text) => _setup(),
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.address,
                        hintText: 'https://localhost',
                      ),
                      validator: (s) {
                        if (s == null || s.isEmpty) {
                          return AppLocalizations.of(context)!.fieldCannotBeEmpty(
                            AppLocalizations.of(context)!.address,
                          );
                        }
                        if (s.contains(RegExp(r'\s'))) {
                          return AppLocalizations.of(context)!.addressInvalid;
                        }
                        final candidate =
                            s.contains("://") ? s : "https://$s";
                        final uri = Uri.tryParse(candidate);
                        if (uri == null || uri.host.isEmpty) {
                          return AppLocalizations.of(context)!.addressInvalid;
                        }
                        return null;
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 8),
                      child: ElevatedButton(
                        onPressed: _setup,
                        child: Text(AppLocalizations.of(context)!.go),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _setup() {
    if (_formKey.currentState!.validate()) {
      BlocProvider.of<AuthCubit>(context).setupServer(urlController.text);
    }
  }
}
