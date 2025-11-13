import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'result.dart';

/// =======================================================
/// Base abstrata do Command
/// =======================================================
abstract class Command<T> extends Notifier<Result<T>?> {
  Command();

  /// --------------------------
  /// Controle se o comando está em execução
  /// _running = true → o "garçom está levando o pedido para a cozinha"
  /// --------------------------
  bool _running = false;
  bool get running => _running;

  /// --------------------------
  /// Último resultado do comando
  /// Pode ser Ok, Error ou null se nunca executado
  /// --------------------------
  Result<T>? get result => state;

  /// --------------------------
  /// Checa se a ação completou com sucesso
  /// --------------------------
  bool get completed => state is Success;

  /// --------------------------
  /// Checa se houve erro na execução
  /// --------------------------
  bool get error => state is Failure;

  /// --------------------------
  /// Limpa o resultado anterior
  /// Ex: o garçom já entregou o prato e agora podemos anotar um novo pedido
  /// --------------------------
  void clearResult() {
    state = null;
  }

  /// --------------------------
  /// Implementação obrigatória do Riverpod 3.0
  /// Define o estado inicial do comando (nunca executado)
  /// null → significa "nenhum pedido feito ainda"
  /// --------------------------
  @override
  Result<T>? build() {
    return null;
  }

  /// --------------------------
  /// Método interno que executa a ação
  /// Recebe uma função assíncrona que retorna Result&gt;T&gt;
  /// --------------------------
  Future<void> _execute(Future<Result<T>> Function() action) async {
    // Se já estiver rodando, não faz nada
    // Evita múltiplos cliques ou múltiplos pedidos na cozinha ao mesmo tempo
    if (_running) return;

    _running = true; // marca como "em execução"
    state = null; // limpa resultado antigo (pedido anterior)

    try {
      // Executa a ação assíncrona (o cozinheiro preparando o prato)
      final r = await action();
      // Guarda o resultado (pedido pronto: Ok ou Error)
      state = r;
    } finally {
      // Quando termina, marca como não rodando (garçom livre)
      _running = false;
    }
  }
}

/// =======================================================
/// Command sem argumento (Command0)
/// =======================================================
typedef CommandAction0<T> = Future<Result<T>> Function();

class Command0<T> extends Command<T> {
  Command0(this._action);

  /// Função que será executada
  final CommandAction0<T> _action;

  /// Executa o comando
  /// Ex: "pegar um pedido sem nenhum detalhe extra"
  Future<void> execute() async {
    await _execute(_action);
  }
}

/// =======================================================
/// Command com 1 argumento (Command1)
/// =======================================================
typedef CommandAction1<T, A> = Future<Result<T>> Function(A arg, Ref ref);

class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final CommandAction1<T, A> _action;

  Future<void> execute(A arg) async {
    await _execute(() => _action(arg, ref));
  }
}
