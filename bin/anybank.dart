import 'package:anybank/conta.dart';
//POO - Programação orientada a objetos, criando uma classe

void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 1000);
  ContaCorrente contaChris = ContaCorrente("Chris", 4000);
  ContaPoupanca contaDenize = ContaPoupanca("Denize", 2000);
  ContaSalario contaCatarina = ContaSalario("Goto Plastic", "12345678", "Catarina", 2300);
  List<Conta> contas = <Conta>[contaMatheus, contaRoberta];


  // iterando a lista de classe contas
  for (Conta conta in contas) {
    conta.imprimeSaldo();
  }
  contaRoberta.receber(5000);
  contaMatheus.receber(500);
  contaMatheus.enviar(200);
  contaChris.imprimeSaldo();
  contaChris.enviar(4300);

  contaDenize.imprimeSaldo();
  contaDenize.enviar(4300);
  contaDenize.calculaRendimento();
  contaDenize.imprimeSaldo();
  contaCatarina.imprimeSaldo();
  contaCatarina.mensagemSalario();
}

