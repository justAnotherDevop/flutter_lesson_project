class BookDomain {
  final String title;
  final List<String> subjects;final bool? copyright;
  final int downloadCount;

  BookDomain({
    required this.title,
    required this.subjects,
    this.copyright,
    required this.downloadCount,
  });
}