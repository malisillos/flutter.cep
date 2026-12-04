import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cep.dart';

class CepService {
  Future<CEP> buscarCEP(String numeroCEP) async {
    final cepLimpo = numeroCEP.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );

    if (cepLimpo.length != 8) {
      throw Exception('Digite um CEP válido');
    }

    final url = Uri.https(
      'viacep.com.br',
      '/ws/$cepLimpo/json/',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Erro ao consultar o CEP');
    }

    final dados = json.decode(response.body);

    if (dados['erro'] == true) {
      throw Exception('CEP não encontrado');
    }

    return CEP.fromJson(dados);
  }
}