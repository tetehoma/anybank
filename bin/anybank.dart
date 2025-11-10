
void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta(titular: "Matheus", saldo:  1000);
  Conta contaRoberta = Conta(titular: "Roberta", saldo: 1000);

  List<Conta> contas = <Conta>[contaMatheus,contaRoberta];

// iterando a lista de classe contas
 for(Conta conta in contas){
  print(conta.titular);
  print(conta.saldo);
 }
}
//POO - Programação orientada a objetos, criando uma classe
class Conta{
  //atributos da classe
  String titular;
  double saldo;
  //função construtora/ molde
  Conta ({this.titular, this.saldo});
}



