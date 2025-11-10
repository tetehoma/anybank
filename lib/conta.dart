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
    imprimeSaldo();
  }

  void enviar(double valor) {
  if (_saldo >= valor) {
      _saldo -= valor;
    }
   _saldo -= valor;
   imprimeSaldo();
  }
  void imprimeSaldo(){
    print("O saldo atual de $titular, é R\$$_saldo.");
  }
}
// há atributos semelhantes da classe conta, entao criamos uma extensao
class ContaCorrente extends Conta{
  ContaCorrente(super.titular, super._saldo);
}

class ContaPoupanca extends Conta{
  ContaPoupanca(super.titular,super._saldo);
}
