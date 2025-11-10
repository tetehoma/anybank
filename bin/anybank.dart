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
  receber(contaMatheus, 500);
  print(contaMatheus.saldo);

  enviar(contaMatheus, 200);
   print(contaMatheus.titular);
  print(contaMatheus.saldo);
}
//função receber saldo
void receber(Conta conta, double valor){
  conta.saldo += valor;
}
void enviar(Conta conta, double valor){
  conta.saldo -= valor;
}
//POO - Programação orientada a objetos, criando uma classe
class Conta {
  //atributos da classe
  String titular;
  double saldo;
  //função construtora/ molde
  Conta(this.titular, this.saldo);
}
