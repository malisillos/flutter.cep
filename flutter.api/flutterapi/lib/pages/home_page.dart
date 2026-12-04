import 'package:flutter/material.dart';
import '../models/cep.dart';
import '../services/cep_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller =
      TextEditingController();

  final CepService service = CepService();

  CEP? cep;

  bool carregando = false;

  Future<void> pesquisar() async {
    if (controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Digite um CEP'),
        ),
      );
      return;
    }

    setState(() {
      carregando = true;
      cep = null;
    });

    try {
      cep = await service.buscarCEP(
        controller.text.trim(),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.toString().replaceFirst('Exception: ', ''),
            ),
          ),
        );
      }
    }

    if (!mounted) return;

    setState(() {
      carregando = false;
    });
  }

  Widget campo(String titulo, String valor) {
    return Card(
      child: ListTile(
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          valor.isNotEmpty ? valor : 'Não informado',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consultar CEP'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: 9,

              decoration: InputDecoration(
                hintText: 'Digite o CEP',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                ),

                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: pesquisar,
                ),
              ),

              onSubmitted: (_) => pesquisar(),
            ),

            const SizedBox(height: 10),

            if (carregando)
              const CircularProgressIndicator(),

            if (cep != null)
              Expanded(
                child: ListView(
                  children: [
                    campo('CEP', cep!.cep),
                    campo('Logradouro', cep!.logradouro),
                    campo('Complemento', cep!.complemento),
                    campo('Bairro', cep!.bairro),
                    campo('Cidade', cep!.cidade),
                    campo('UF', cep!.uf),
                    campo('Estado', cep!.estado),
                    campo('Região', cep!.regiao),
                    campo('Código IBGE', cep!.ibge),
                    campo('GIA', cep!.gia),
                    campo('DDD', cep!.ddd),
                    campo('SIAFI', cep!.siafi),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
