
void main() {
  List<String> contas = <String> ["Matheus","Roberta"];
  List<double> saldos = <double> [1000,1000];
  //conjunto de informações

  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 2000);
}

class Conta{
  String titular;
  double saldo;
  //função construtora/ molde
  Conta (this.titular, this.saldo);
}



