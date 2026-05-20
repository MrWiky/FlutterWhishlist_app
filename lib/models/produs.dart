class Produs {
  String nume;
  double pret;
  bool cumparat;

  Produs({
    required this.nume,
    required this.pret,
    this.cumparat = false,
  });
}