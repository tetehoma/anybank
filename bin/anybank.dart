
import 'package:anybank/conta.dart';

void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 1000);

  List<Conta> contas = <Conta>[contaMatheus, contaRoberta];

  // iterando a lista de classe contas
  for (Conta conta in contas) {
    conta.imprimeSaldo();
  }
  contaRoberta.receber(5000);
  contaMatheus.receber(500);
  contaMatheus.enviar(200);
}
//POO - Programação orientada a objetos, criando uma classe
