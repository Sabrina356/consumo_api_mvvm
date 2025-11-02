import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/product_service.dart';
import 'viewmodels/product_list_viewmodel.dart';
import 'views/product_list_view.dart';

void main() {
  runApp(const CatalogoOnlineApp());
}

class CatalogoOnlineApp extends StatelessWidget {
  const CatalogoOnlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductListViewModel(ProductService()),
        ),
      ],
      child: MaterialApp(
        title: 'Catálogo Online',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.light,
        ),
        home: const ProductListView(),
      ),
    );
  }
}
