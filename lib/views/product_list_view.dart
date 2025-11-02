import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/product_list_viewmodel.dart';
import '../widgets/product_tile.dart';
import 'product_detail_view.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductListViewModel>(
      builder: (_, vm, __) {
        switch (vm.status) {
          case LoadStatus.loading:
            return Scaffold(
              appBar: AppBar(title: const Text('Catálogo Online')),
              body: const Center(child: CircularProgressIndicator()),
            );

          case LoadStatus.error:
            return Scaffold(
              appBar: AppBar(title: const Text('Catálogo Online')),
              body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 56, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      'Não foi possível carregar os produtos.',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      vm.errorMessage ?? 'Erro desconhecido.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: vm.fetchProducts,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );

          case LoadStatus.success:
            return Scaffold(
              appBar: AppBar(title: const Text('Catálogo Online')),
              body: ListView.builder(
                itemCount: vm.products.length,
                itemBuilder: (_, index) {
                  final product = vm.products[index];
                  return ProductTile(
                    product: product,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ProductDetailView(product: product),
                        ),
                      );
                    },
                  );
                },
              ),
            );

          case LoadStatus.idle:
          default:
            Future.microtask(() => context.read<ProductListViewModel>().fetchProducts());
            return Scaffold(
              appBar: AppBar(title: const Text('Catálogo Online')),
              body: const Center(child: CircularProgressIndicator()),
            );
        }
      },
    );
  }
}
