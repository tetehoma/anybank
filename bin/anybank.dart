import 'package:anybank/conta.dart';
//POO - Programação orientada a objetos, criando uma classe

void main() {
  //representação do objeto/ instanciando uma classe
  ContaCorrente contaChris = ContaCorrente("Chris", 4000);
  ContaPoupanca contaDenize = ContaPoupanca("Denize", 2000);
  ContaSalario contaCatarina = ContaSalario("Goto Plastic", "12345678", "Catarina", 2300);

  contaChris.imprimeSaldo();
  contaChris.enviar(4300);
  contaDenize.imprimeSaldo();
  contaDenize.enviar(4300);
  contaDenize.calculaRendimento();
  contaCatarina.mensagemSalario();
}

