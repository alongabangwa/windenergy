import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:windenergy/features/domain/repositories/authentication_repository.dart';
import 'package:windenergy/features/domain/repositories/profile_repository.dart';
import 'package:windenergy/utils/result.dart';

/// Page TEMPORAIRE pour tester le service Firebase. À supprimer ensuite.
class FirebaseTestPage extends StatefulWidget {
  const FirebaseTestPage({super.key});

  @override
  State<FirebaseTestPage> createState() => _FirebaseTestPageState();
}

class _FirebaseTestPageState extends State<FirebaseTestPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  String _message = "Remplis les champs puis clique sur un bouton.";

  final _auth = GetIt.instance<AuthenticationRepository>();
  final _profile = GetIt.instance<ProfileRepository>();

  Future<void> _signUp() async {
    final r = await _auth.signUp(
        fullName: _name.text, email: _email.text, password: _password.text);
    _show("signUp", r);
  }

  Future<void> _signIn() async {
    final r = await _auth.signIn(email: _email.text, password: _password.text);
    _show("signIn", r);
  }

  Future<void> _readProfile() async {
    final r = await _profile.readProfile();
    if (r is Success) {
      setState(() => _message = "readProfile OK : ${(r as Success).value?.fullName}");
    } else if (r is Error) {
      setState(() => _message = "readProfile ERREUR : ${(r as Error).reason}");
    }
  }

  Future<void> _signOut() async {
    final r = await _auth.signOut();
    _show("signOut", r);
  }

  void _show(String action, Result r) {
    setState(() {
      if (r is Success) {
        _message = "$action : SUCCÈS";
      } else if (r is Error) {
        _message = "$action : ERREUR -> ${r.reason}";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test Firebase")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: _name, decoration: const InputDecoration(labelText: "Nom complet")),
            TextField(controller: _email, decoration: const InputDecoration(labelText: "E-mail")),
            TextField(controller: _password, obscureText: true, decoration: const InputDecoration(labelText: "Mot de passe (6 caractères min.)")),
            const SizedBox(height: 16),
            Wrap(spacing: 8, children: [
              ElevatedButton(onPressed: _signUp, child: const Text("S'inscrire")),
              ElevatedButton(onPressed: _signIn, child: const Text("Se connecter")),
              ElevatedButton(onPressed: _readProfile, child: const Text("Lire mon profil")),
              ElevatedButton(onPressed: _signOut, child: const Text("Se déconnecter")),
            ]),
            const SizedBox(height: 24),
            Text(_message),
          ],
        ),
      ),
    );
  }
}