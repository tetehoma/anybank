void main() {
  //representação do objeto/ instanciando uma classe
  Conta contaMatheus = Conta("Matheus", 1000);
  Conta contaRoberta = Conta("Roberta", 1000);

  List<Conta> contas = <Conta>[contaMatheus, contaRoberta];

  // iterando a lista de classe contas
  for (Conta conta in contas) {
    print(conta.titular);
    print(conta._saldo);
  }
  contaMatheus.receber(500);
  print(contaMatheus._saldo);

  contaMatheus.enviar(200);
  print(contaMatheus.titular);
  print(contaMatheus._saldo);
}
//POO - Programação orientada a objetos, criando uma classe
class Conta {
  //atributos da classe/definindo como variavel privada
  //o acesso é possivel porque a classe ainda esta aqui dentro
  String titular;
  double _saldo;
  //função construtora/ molde
  Conta(this.titular, this._saldo);

  //implmentando funcoes na classe/ metodos
  void receber(double valor) {
    _saldo += valor;
  }

  void enviar(double valor) {
  if (_saldo >= valor) {
      _saldo -= valor;
    }
   _saldo -= valor;
  }
}
