abstract class BaseRefreshTabKey {
  String toKey();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BaseRefreshTabKey && other.toKey() == toKey();
  }

  @override
  int get hashCode => toKey().hashCode;
}

class BaseRefreshTabIndexKey extends BaseRefreshTabKey {
  final int index;

  BaseRefreshTabIndexKey(this.index);

  @override
  String toKey() => '$index';
}
