import 'package:anybank/conta.dart';
//POO - Programação orientada a objetos, criando uma classe

void main() {
  //representação do objeto/ instanciando uma classe
  ContaCorrente contaChris = ContaCorrente("Chris", 4000);
  ContaPoupanca contaDenize = ContaPoupanca("Denize", 2000);
  ContaSalario contaCatarina = ContaSalario("Goto Plastic", "12345678", "Catarina", 2300);
  ContaEmpresa contaMatheus = ContaEmpresa("Matheus", 800);
  ContaInvestimento contaRoberta = ContaInvestimento("Roberta", 800);

  contaMatheus.enviar(600);
  contaRoberta.receber(1000);
}

