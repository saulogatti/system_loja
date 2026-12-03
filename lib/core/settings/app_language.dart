/// Idioma escolhido para o aplicativo nas configurações.
///
/// {@category utilitarios}
/// {@subCategory Sistema}
///
/// [system] segue o idioma do sistema operacional; os demais fixam o idioma
/// do app, independente do sistema.
enum AppLanguage {
  /// Segue o idioma do sistema operacional.
  system(null),

  /// Português.
  portuguese('pt'),

  /// Inglês.
  english('en');

  const AppLanguage(this.languageCode);

  /// Código do idioma (`pt`, `en`), ou `null` para seguir o sistema.
  final String? languageCode;
}
