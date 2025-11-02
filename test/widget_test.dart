import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// troque pelo NOME que está no seu pubspec.yaml
// se no pubspec tiver "name: consumo_api_mvvm", use essa linha:
import 'package:catalogo_online/main.dart';
// alternativa que sempre funciona:  import '../lib/main.dart';

void main() {
  testWidgets('App carrega e mostra título e loading', (tester) async {
    await tester.pumpWidget(const CatalogoOnlineApp());

    // Título da AppBar
    expect(find.text('Catálogo Online'), findsOneWidget);

    // Primeira tela mostra loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
