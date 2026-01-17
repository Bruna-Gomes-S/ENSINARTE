import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'Bancodedados.dart';
import 'package:url_launcher/url_launcher.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializa o Hive antes de carregar a App
  await Bancodedados.instance.init();
  
  runApp(const MaterialApp(
    home: LoginPage(),
    debugShowCheckedModeBanner: false,
    title: 'Agenda Escolar Hive', 
  ));
}

// CORES E ESTILO
const Color primaryDark = Color.fromARGB(255, 15, 39, 21);
const Color primaryMedium = Color.fromARGB(255, 32, 67, 37);
const Color primaryLight = Color.fromARGB(255, 51, 100, 44);

// --- TELA DE LOGIN ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  void _login() async {
    bool isValid = await Bancodedados.instance.validarLogin(
      _userController.text.trim(), 
      _passController.text.trim()
    );
    if (isValid) {
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomePage()));
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuário ou Senha incorretos'), backgroundColor: Colors.red)
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [primaryDark, primaryLight], begin: Alignment.topCenter)
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                const Icon(Icons.school, size: 100, color: Colors.white),
                const SizedBox(height: 20),
                const Text("SISTEMA ESCOLAR", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 40),
                TextField(
                  controller: _userController,
                  decoration: InputDecoration(
                    filled: true, fillColor: Colors.white,
                    hintText: "Usuário",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                    prefixIcon: const Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true, fillColor: Colors.white,
                    hintText: "Senha",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity, height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: primaryDark),
                    onPressed: _login, child: const Text("ENTRAR")
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- HOME PAGE ---
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> _alunos = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _atualizarDados();
  }

  void _atualizarDados() async {
    setState(() => _isLoading = true);
    final alunos = await Bancodedados.instance.readAll();
    setState(() {
      _alunos = alunos;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agenda de Alunos"),
        backgroundColor: primaryDark,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: primaryDark),
              accountName: Text("Administrador"), accountEmail: Text("admin@escola.com"),
              currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.admin_panel_settings, color: primaryDark)),
            ),
            ListTile(leading: const Icon(Icons.exit_to_app), title: const Text("Sair"), onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()))),
          ],
        ),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator()) 
        : ListView.builder(
            itemCount: _alunos.length,
            itemBuilder: (context, index) {
              final a = _alunos[index];
              return Card(
                child: ListTile(
                  title: Text(a['crianca']),
                  subtitle: Text("Responsável: ${a['responsavel']}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await Bancodedados.instance.delete(a['id']);
                      _atualizarDados();
                    },
                  ),
                ),
              );
            },
          ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryDark,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          // Exemplo rápido de cadastro para teste
          await Bancodedados.instance.create({
            'crianca': 'Aluno Teste ${DateTime.now().second}',
            'responsavel': 'Responsável Teste',
            'telefone': '99999-9999',
            'email': 'teste@email.com',
            'turma_id': null
          });
          _atualizarDados();
        },
      ),
  );
  }
}