
//criando uma classe abstrata que nao pode ser acessada
abstract class Conta {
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
    imprimeSaldo();
  }

  void imprimeSaldo() {
    print("O saldo atual de $titular, é R\$$_saldo.");
  }
}

// há atributos semelhantes da classe conta, entao criamos uma extensao
class ContaCorrente extends Conta {
  double emprestimo = 300;

  ContaCorrente(super.titular, super._saldo);
  //sobrescrita de método

  @override
  void enviar(double valor) {
    if (_saldo + emprestimo >= valor) {
      _saldo -= valor;
      imprimeSaldo();
    }
  }
}

class ContaPoupanca extends Conta {
  double rendimento = 0.05;
  ContaPoupanca(super.titular, super._saldo);

  void calculaRendimento() {
    _saldo += _saldo * rendimento;
  }
}

class ContaSalario extends Conta {
  String cnpjEmpresa;
  String nomeEmpresa;
  ContaSalario(this.nomeEmpresa, this.cnpjEmpresa, super.titular, super._saldo);
  
  void mensagemSalario(){
    print("O salário da $nomeEmpresa, de CNPJ $cnpjEmpresa no valor de R\$$_saldo, foi depositado");
  }
}
//propriedade que é comum e especifica de um objeto somente

mixin Imposto{
  double taxa = 0.03;

  double valorTaxado(double valor){
    return valor * taxa;
  }
}

class ContaEmpresa extends Conta with Imposto{
  ContaEmpresa(super.titular, super._saldo);
  @override
  void enviar(double valor){
    if(_saldo >= valor + valorTaxado(valor)){
      _saldo -= valor + valorTaxado(valor);
      imprimeSaldo();
    }
  }
  @override
  void receber(double valor){
    _saldo += valor - valorTaxado(valor);
    imprimeSaldo();
  }
}
class ContaInvestimento extends Conta with Imposto{
  ContaInvestimento(super.titular, super._saldo);
  @override
  void enviar(double valor){
      if(_saldo >= valor + valorTaxado(valor)){
        _saldo -= valor + valorTaxado(valor);
        imprimeSaldo();
      }
  }
  @override
  void receber(double valor){
    _saldo += valor + valorTaxado(valor);
    imprimeSaldo();
  }
  
}