import 'package:flutter_cripto/Pages/Det_Page.dart';
import 'package:flutter_cripto/Pages/add_coin.dart';
import 'package:flutter_cripto/Pages/favoritos.dart';
import 'package:flutter_cripto/models/coin_model.dart';
import 'package:flutter_cripto/repository/coin_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart'; 
import 'package:intl/intl.dart'; // formatação de tipos de moedas

class CoinPage extends StatefulWidget {
  //StatelessWidget: nunca mudam seu estado, img etc
  //StatefulWidget: Permite mudar o estado de uma variável

  const CoinPage({super.key});

  @override
  _CoinPageState createState() => _CoinPageState(); // ignore: library_private_types_in_public_api
}

class CoinPage2 extends StatelessWidget {
  const CoinPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const CoinPage(),
        '/add': (context) => const AddCoin(),
        '/fav': (context) => const FavPage(),
      },
    );
  }
}

class _CoinPageState extends State<CoinPage> {
  final tabela = CoinRepository.tabela; //Declaração de 'tabela'

  NumberFormat real = NumberFormat.currency( //declaração de moeda Brasileira e seu simbolo(R$)
    locale: 'pt-BR',
    name: 'R\$', //O simbolo '$' é utilizado para interpolação, por isso é utilizado o simbolo '\' logo antes
  );

  List<Coin> selecionadas = []; //Declaração de 'selecionadas' como a lista de 'MyCoins'

  AppBarDinamica() {    // ignore: strict_top_level_inference, non_constant_identifier_names
    if (selecionadas.isEmpty) { //se 'selecionadas' não estiver marcado aparecerá o nome 'Cripto'
      return AppBar( //retorna 1° variável de 'AppBar'
        title: Text('Cripto'), //titulo
        titleTextStyle: TextStyle( //Persoliazação de testo
          color: Colors.white,//Cor da fonte do texto
          fontSize: 38, //Tamanho do texto
          fontWeight: FontWeight.bold, //Fonte do texto
        ),
        backgroundColor: Colors.deepPurple[700], //Backgroud de 1° variável de 'AppBar'
      );
    } else { //se não estiver marcado, aparecerá o botão de retorno para a opção anterior
      return AppBar( //Retorna 2° 'AppBar'
        leading: IconButton( //Chama a função Botão icone
          onPressed: () { //função de clique
            setState(() { //atualizar estado
              selecionadas = []; // todas as opções selecionadas recebem 'vazio' (Retornam ao estado original)
            });
          }, 
          icon: Icon(  // chamada de icone
            Icons.arrow_back, //seleção de icone
            color: Colors.black) //definição de cor do icone
          ), 
        backgroundColor: Colors.tealAccent[700], //Backgroud de 2° variável de 'AppBar'
        title: Text('${selecionadas.length} Selecionadas'), // texto exibido na 'AppBar', retorno de contagem se 'coin' selecionadas e em seguida a palavra 'Selecionadas' 
        titleTextStyle: TextStyle( //Personalização do texto
          color: Colors.black, //cor do texto
          fontSize: 25, //tamanho do texto
          fontWeight: FontWeight.bold, //Fonte do texto
        ), 
      );
    }
  }
  void detPage(Coin coin) { 
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetPage(coin: coin,),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( //Scaffold: Trazer toda a formatação nescessária para criar um App (Scaffold faz parte da biblioteca 'MaterialApp')

      appBar: AppBarDinamica(), //Titulo 1 (Presente no topo da página)

      body: ListView.separated( //Corpo da aplicação

        itemBuilder: (BuildContext context, int coin) {
             //itemBuilder: função que controi as linhas
          return ListTile(
            // retorna ListTile
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),

            leading:
                (selecionadas.contains(
                  tabela[coin],
                )) //Define os parametros para o 'Icone'
                ? CircleAvatar(
                    // Se 'coin' estiver em estado 'selecionadas' então o 'Icone' altera para os parametros a baixo
                    backgroundColor:
                        Colors.tealAccent[700], //Cor de fundo de 'Icone'
                    child: Icon(
                      // chama função 'Filho'(child) que trás função 'Icon'
                      Icons.check, //Definição de icone utilizado
                      color: Colors.white, //cor do icone
                    ),
                  )
                : SizedBox(
                    // Se 'coin' não estiver em estado 'selecionadas' então o 'Icone' altera para os parametros a baixo
                    width: 40, //tamanho do icone
                    child: Image.asset(
                      // chama 'Icone' presente na classe 'coin' atráves de 'tabela'
                      tabela[coin].icone,
                    ),
                  ),

            title: Text( //Definição de texto 
              tabela[coin].nome, //chama 'nome' presente na classe 'coin' atráves de 'tabela'
              style: TextStyle( //Personalização de texto
                fontSize: 20, //tamanho do texto
                fontWeight: FontWeight.bold), //fone do texto
            ), //Texto seguinte da imagem

            trailing: Text(
              real.format(tabela[coin].preco),
            ), //formatação utilizando a variável 'real' criada e a 'tabela' criada em 'coin_repository.dart'

            selected: selecionadas.contains(
              tabela[coin],
            ), //função do 'ListTile' que seleciona (True ou False)

            selectedColor: Colors.tealAccent[700],
            //selectedColor: altera a cor de elementos
            //selectedFileColor: altera a coloração do fundo de um elemento

            onLongPress: () {
              setState(() {
                //informa ao flutter que a tela precisa ser redesenhada, dentro de 'setState' que a função de mudança precisa ser colocada
                (selecionadas.contains(
                      tabela[coin],
                    )) //Seleciona 'Selecionadas' e 'coin' presente em 'tabela'
                    ? selecionadas.remove(
                        tabela[coin],
                      ) //Se 'coin' for 'Selecionadas' então ele retorna 'coin' ao estado original
                    : selecionadas.add(
                        tabela[coin],
                      ); //Se 'coin' não for 'Selecionadas' então ele retorna 'coin' ao estado 'selecionadas'
              });
            },
            onTap: () => detPage(tabela[coin]), //chamar uma segunda tela
          );

        },

        padding: EdgeInsets.all(5), // espaçamento de 16 em cada borda, evita ficar grudado nas laterais
        separatorBuilder: (_, _) => Divider(), //separador
        itemCount: tabela.length, //length: tamanho da variável
      ),
      floatingActionButton: SpeedDial(

        iconTheme: IconThemeData(color: Colors.white),
        icon:  Icons.add,
        activeIcon: Icons.close,
        backgroundColor: Colors.blue[700],

        children: [

          SpeedDialChild(
            onTap: () => Navigator.pushNamed(context, '/add'),
            backgroundColor: Colors.blue,
            label: 'Adicionar',
            labelStyle: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
            child: Icon(Icons.add, size: 30, color: Colors.white),
          ),

          SpeedDialChild(
            onTap: () => Navigator.pushNamed(context, '/fav'),
            backgroundColor: Colors.teal,
            label: 'Comprar',
            labelStyle: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 16),
            child: Icon(Icons.attach_money_outlined, size: 30, color: Colors.white),
          ),

        ],
      ),
    );
  }
}