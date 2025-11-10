
void main() {
  //representação do objeto
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 2000);

  List<Conta> contas = <Conta>[contaMatheus,contaRoberta];

 for(Conta conta in contas){
  print(conta.titular);
  print(conta.saldo);
 }
}
//POO - Programação orientada a objetos
class Conta{
  String titular;
  double saldo;
  //função construtora/ molde
  Conta (this.titular, this.saldo);
}



