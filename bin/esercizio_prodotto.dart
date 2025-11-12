import 'package:esercizio_prodotto/esercizio_prodotto.dart' as esercizio_prodotto;

class Prodotto {
  int id;
  String nome;
  double prezzo;

  // Costruttore principale
  Prodotto(this.id, this.nome, this.prezzo);

  // Costruttore nominato con sconto del 20%
  Prodotto.sconto(this.id, this.nome, this.prezzo) {
    prezzo = prezzo * 0.8;
  }

  @override
  String toString() {
    return 'Prodotto ID: $id, Nome: $nome, Prezzo: €${prezzo.toStringAsFixed(2)}';
  }
}

void main(List<String> arguments) {
  //print('Hello world: ${esercizio_prodotto.calculate()}!');
  // Creo un prodotto normale
  Prodotto prodotto1 = Prodotto(1, 'Mouse', 25.0);

  // Creo un prodotto con sconto
  Prodotto prodotto2 = Prodotto.sconto(2, 'Tastiera', 50.0);

  // Stampo i risultati
  print('Prodotti disponibili:\n');
  print(prodotto1);
  print(prodotto2);

}
