import 'dart:convert';
import 'package:http/http.dart' as http;

class CEPService {
  static String token = "25975|UYnxxcoqC6krIsXSDsDmPiksVUfdomdU";

  static Future<Map<String, dynamic>?> getCEP(String cep) async {
    try {
      final response = await http.get(
        Uri.parse("https://api.invertexto.com/v1/cep/$cep?token=$token"),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      print("Erro CEP: $e");
      return null;
    }
  }
}