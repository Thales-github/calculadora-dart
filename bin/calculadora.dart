import 'dart:io';

void main() {
  double numeroUm = 0;
  double numeroDois = 0;
  List<String> operadoresAceitos = ["+", "-", "*", "/"];
  String operadorDigitado = "";

  void soma() {
    print(numeroUm + numeroDois);
  }

  void subtracao() {
    print(numeroUm - numeroDois);
  }

  void multiplicacao() {
    print(numeroUm * numeroDois);
  }

  void divisao() {
    print(numeroUm / numeroDois);
  }

  void salvaNumeroUm() {
    print("Digite o 1º número:");
    String? numero = stdin.readLineSync();

    if (numero == null || numero.isEmpty) {
      print("Valor inválido! Tente novamente.");
      salvaNumeroUm();
    } else {
      double? numeroConvertido = double.tryParse(numero);
      if (numeroConvertido == null) {
        print("Número inválido! Tente novamente.");
        salvaNumeroUm();
      } else {
        numeroUm = numeroConvertido;
      }
    }
  }

  void salvaNumeroDois() {
    print("Digite o 2º número:");
    String? numero = stdin.readLineSync();

    if (numero == null || numero.isEmpty) {
      print("Valor inválido! Tente novamente.");
      salvaNumeroDois();
    } else {
      double? numeroConvertido = double.tryParse(numero);
      if (numeroConvertido == null) {
        print("Número inválido! Tente novamente.");
        salvaNumeroDois();
      } else {
        numeroDois = numeroConvertido;
      }
    }
  }

  void executarOperacao() {
    switch (operadorDigitado) {
      case "+":
        soma();
        break;
      case "-":
        subtracao();
        break;
      case "*":
        multiplicacao();
        break;
      case "/":
        if (numeroDois == 0) {
          print("Erro: Divisão por zero não é permitida!");
        } else {
          divisao();
        }
        break;
    }
  }

  void validaOperador() {
    print("Digite o operador $operadoresAceitos:");
    String? operador = stdin.readLineSync();

    if (operador == null || !operadoresAceitos.contains(operador)) {
      print("Operador inválido! Tente novamente.");
      validaOperador();
    } else {
      operadorDigitado = operador;
      executarOperacao();
    }
  }

  salvaNumeroUm();
  salvaNumeroDois();
  validaOperador();
}