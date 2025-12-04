import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cripto/models/coin_model.dart';
import 'package:intl/intl.dart';

class DetPage extends StatefulWidget {
  final Coin coin;

  const DetPage({super.key, required this.coin});

  @override
  State<DetPage> createState() => _DetPageState();
  // _DetPageState createState() => _DetPageState();
}

class _DetPageState extends State<DetPage> {
  NumberFormat real = NumberFormat.currency(
    //declaração de moeda Brasileira e seu simbolo(R$)
    locale: 'pt-BR',
    name:
        'R\$', //O simbolo '$' é utilizado para interpolação, por isso é utilizado o simbolo '\' logo antes
  );
  final _form = GlobalKey<FormState>();
  final _valor = TextEditingController();
  double quantidade = 0;

  @override
  void initState() {
    widget.coin;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.coin.nome),
        backgroundColor: Colors.deepPurple[800],
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center, //alinhamento de 'Row'
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              SizedBox(
                width: 60,
                height: 150,
                child: Image.asset(widget.coin.icone),
              ),

              Container(width: 20),

              Text(
                real.format(widget.coin.preco),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple[900],
                ),
              ),
            ],
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Container(
              margin: EdgeInsets.only(bottom: 15),
              alignment: Alignment.center,
              child: Text(
                '$quantidade ${widget.coin.sigla}',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.deepPurple[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 190,
            width: 350,
            child: Form(
              key: _form,
              child: TextFormField(
                controller: _valor,
                style: TextStyle(fontSize: 22),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Valor',
                  labelStyle: TextStyle(
                    color: Colors.deepPurple[700],
                    fontWeight: FontWeight.bold,
                  ),
                  prefixIcon: Icon(
                    Icons.attach_money_outlined,
                    color: Colors.deepPurple[700],
                  ),
                ),
                keyboardType: TextInputType.number, //Tipo de teclado
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Informe o valor da compra';
                  } else if (double.parse(value) < 50) {
                    return 'Compra minima é de R\$ 50,0';
                  }
                  return null;
                },
                onChanged: (value) {
                  setState(() {
                    quantidade = (value.isEmpty)
                        ? 0
                        : double.parse(value) / widget.coin.preco;
                  });
                },
              ),
            ),
          ),
          Container(
            alignment: Alignment.bottomCenter,
            width: 200,
            child: ElevatedButton(
              style: ButtonStyle(),
              onPressed: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check, color: Colors.black, size: 20),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('Comprar', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},

        backgroundColor: Colors.deepPurple[800],
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
