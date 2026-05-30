import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Investigación y Desarrollo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003366)),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF003366),
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFE0E0E0),
          selectedItemColor: Color(0xFF003366),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const ClientesScreen(),
    const ProyectosScreen(),
    const FormulacionesScreen(),
    const ReaccionesScreen(),
    const EscalamientoScreen(),
    const DocumentacionScreen(),
    const TrazabilidadScreen(),
    const DashboardScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/logo_tepsol.png', height: 40),
            const SizedBox(width: 10),
            const Text("Investigación y Desarrollo"),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Clientes"),
          BottomNavigationBarItem(icon: Icon(Icons.science), label: "Proyectos"),
          BottomNavigationBarItem(icon: Icon(Icons.biotech), label: "Formulaciones"),
          BottomNavigationBarItem(icon: Icon(Icons.science_outlined), label: "Reacciones"),
          BottomNavigationBarItem(icon: Icon(Icons.factory), label: "Escalamiento"),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: "Documentación"),
          BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: "Trazabilidad"),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
        ],
      ),
    );
  }
}

// ====================== PANTALLAS ======================

class ClientesScreen extends StatelessWidget {
  const ClientesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Clientes registrados:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _buildCard("Cliente 1 - Empresa Química"),
        _buildCard("Cliente 2 - Fábrica de Adhesivos"),
        _buildCard("Cliente 3 - Industria Automotriz"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}

class ProyectosScreen extends StatelessWidget {
  const ProyectosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Proyectos activos:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        _buildCard("Proyecto A - Resina Alquídica"),
        _buildCard("Proyecto B - Adhesivo Base Agua"),
        _buildCard("Proyecto C - Recubrimiento Industrial"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}

class FormulacionesScreen extends StatelessWidget {
  const FormulacionesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Nueva formulación:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
              decoration: const InputDecoration(
                  labelText: "Nombre de la fórmula",
                  border: OutlineInputBorder())),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF003366),
              foregroundColor: Colors.white),
          child: const Text("Guardar"),
        ),
      ],
    );
  }
}

class ReaccionesScreen extends StatelessWidget {
  const ReaccionesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Registro de reacciones:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        _buildCard("Reacción 1 - Temp: 80°C, RPM: 200"),
        _buildCard("Reacción 2 - Temp: 95°C, RPM: 300"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}

class EscalamientoScreen extends StatelessWidget {
  const EscalamientoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Escalamiento industrial:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        _buildCard("1 kg → 5 kg"),
        _buildCard("5 kg → 20 kg"),
        _buildCard("20 kg → 200 kg"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}

class DocumentacionScreen extends StatelessWidget {
  const DocumentacionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Documentación generada:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        _buildCard("Ficha Técnica - Adhesivo X"),
        _buildCard("SDS - Resina Y"),
        _buildCard("Certificado de Calidad - Proyecto Z"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}

class TrazabilidadScreen extends StatelessWidget {
  const TrazabilidadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Trazabilidad de lotes:",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        _buildCard("Lote 001 - Adhesivo X"),
        _buildCard("Lote 002 - Resina Y"),
        _buildCard("Lote 003 - Recubrimiento Z"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(title, style: GoogleFonts.poppins(fontSize: 16)),
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: const EdgeInsets.all(16),
      crossAxisCount: 2,
      children: [
        _buildCard("Producción total: 1200 kg"),
        _buildCard("Clientes activos: 45"),
        _buildCard("Proyectos en curso: 12"),
        _buildCard("Formulaciones registradas: 30"),
      ],
    );
  }

  Widget _buildCard(String title) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(8),
      child: Center(
        child: Text(title,
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
