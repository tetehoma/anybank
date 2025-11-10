
void main() {
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 2000);

  List<Conta> contas = <Conta>[contaRoberta, contaMatheus];

  //acessando valores
  print(contaMatheus.titular);
  print(contaMatheus.saldo);

  print(contaRoberta.titular);
  print(contaRoberta.saldo);
  //alterar valor de saldo
  contaRoberta.saldo = 5000;
  print(contaRoberta.saldo);
}

class Conta{
  String titular;
  double saldo;
  //função construtora/ molde
  Conta (this.titular, this.saldo);
}



