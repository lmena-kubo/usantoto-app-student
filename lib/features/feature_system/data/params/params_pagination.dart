
class ParamsPagination {
  int offset;
  int limit;
  String filter;

  ParamsPagination({
    required this.offset,
    this.limit = 20,
    required this.filter
  });
}