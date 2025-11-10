
void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 2000);

  List<Conta> contas = <Conta>[contaMatheus,contaRoberta];

// iterando a lista de classe contas
 for(Conta conta in contas){
  print(conta.titular);
  print(conta.saldo);
 }
}
//POO - Programação orientada a objetos, criando uma classe
class Conta{
  String titular;
  double saldo;
  //função construtora/ molde
  Conta (this.titular, this.saldo);
}



