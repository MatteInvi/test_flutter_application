import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/ticket.dart';

class TicketService {
  static const String baseUrl = 'http://localhost:8080/api/tickets'; 

  static Future<List<Ticket>> getTickets() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((t) => Ticket.fromJson(t)).toList();
    } else {
      throw Exception('Errore nel caricamento dei ticket');
    }
  }
}
