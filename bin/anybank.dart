void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 1000);

  List<Conta> contas = <Conta>[contaMatheus, contaRoberta];

  // iterando a lista de classe contas
  for (Conta conta in contas) {
    print(conta.titular);
    print(conta.saldo);
  }
  contaMatheus.receber(500);
  print(contaMatheus.saldo);

  contaMatheus.enviar(200);
  print(contaMatheus.titular);
  print(contaMatheus.saldo);
}
//POO - Programação orientada a objetos, criando uma classe
class Conta {
  //atributos da classe
  String titular;
  double saldo;
  //função construtora/ molde
  Conta(this.titular, this.saldo);

  //implmentando funcoes na classe
  void receber(double valor) {
    saldo += valor;
  }

  void enviar(double valor) {
   saldo -= valor;
  }
}
