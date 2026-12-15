/// Equivale a `PaginationDTO` del backend.
final class PageRequest {
  const PageRequest({
    this.page = 1,
    this.recordsNumber = 20,
    this.filter = '',
    this.id,
    this.id2,
    this.email,
  });

  final int page;
  final int recordsNumber;
  final String filter;
  final int? id;
  final int? id2;
  final String? email;
}
