import 'package:belajarflutter/ui/produk_detail.dart';
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:material_ui/material_ui.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Data Produk'),
        actions: [
          IconButton(
            tooltip: 'Tambah Produk',
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProdukForm()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: const [
          ItemProduk(
            kodeProduk: 'A001',
            namaProduk: 'Kulkas',
            hargaProduk: 30000,
          ),
          ItemProduk(
            kodeProduk: 'A002',
            namaProduk: 'Playstation',
            hargaProduk: 30000,
          ),
          ItemProduk(
            kodeProduk: 'A003',
            namaProduk: 'Radio',
            hargaProduk: 30000,
          ),
        ],
      ),
    );
  }
}

class ItemProduk extends StatelessWidget {
  final String kodeProduk;
  final String namaProduk;
  final int hargaProduk;

  const ItemProduk({
    super.key,
    required this.kodeProduk,
    required this.namaProduk,
    required this.hargaProduk,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(namaProduk),
        subtitle: Text(hargaProduk.toString()),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProdukDetail(
                kodeProduk: kodeProduk,
                namaProduk: namaProduk,
                hargaProduk: hargaProduk,
              ),
            ),
          );
        },
      ),
    );
  }
}
