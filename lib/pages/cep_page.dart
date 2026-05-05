import 'package:flutter/material.dart';
import 'package:api_alunos/services/cep_service.dart';

class CEPPage extends StatefulWidget {
  const CEPPage({super.key});

  @override
  State<CEPPage> createState() => _CEPPageState();
}

class _CEPPageState extends State<CEPPage> {
  final TextEditingController controller = TextEditingController();

  String result = "";

  Future<void> buscarCEP() async {
    final cep = controller.text;

    if (cep.length != 8) {
      setState(() {
        result = "CEP inválido";
      });
      return;
    }

    final data = await CEPService.getCEP(cep);

    if (data != null) {
      setState(() {
        result = """
Rua: ${data["street"]}
Bairro: ${data["district"]}
Cidade: ${data["city"]}
Estado: ${data["state"]}
        """;
      });
    } else {
      setState(() {
        result = "Erro ao buscar CEP";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent[100],
      appBar: AppBar(
        backgroundColor: Colors.black54,
        title: Text(
          "Consulta de CEP",
          style: TextStyle(color: Colors.grey[100]),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.location_on, size: 60, color: Colors.pinkAccent),

                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Digite o CEP",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: buscarCEP,
                    icon: Icon(Icons.search),
                    label: Text("Buscar"),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      backgroundColor: Colors.pinkAccent,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    result,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}