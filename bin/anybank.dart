
import 'package:anybank/conta.dart';

void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 1000);
  ContaCorrente contaChris = ContaCorrente("Chris", 4000);
  ContaCorrente contaDenize = ContaCorrente("Denize", 2000);
  List<Conta> contas = <Conta>[contaMatheus, contaRoberta];

  // iterando a lista de classe contas
  for (Conta conta in contas) {
    conta.imprimeSaldo();
  }
  contaRoberta.receber(5000);
  contaMatheus.receber(500);
  contaMatheus.enviar(200);
  contaChris.imprimeSaldo();
  contaChris.receber(100);

  contaDenize.imprimeSaldo();
  contaDenize.enviar(200);
}
//POO - Programação orientada a objetos, criando uma classe
