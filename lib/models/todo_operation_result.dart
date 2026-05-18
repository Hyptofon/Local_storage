sealed class TodoOperationResult {
  const TodoOperationResult();
}

final class TodoOperationSuccess extends TodoOperationResult {
  const TodoOperationSuccess();
}

final class TodoOperationFailure extends TodoOperationResult {
  final String message;

  const TodoOperationFailure(this.message);
}
