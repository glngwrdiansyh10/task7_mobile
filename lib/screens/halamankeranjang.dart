import 'package:flutter/material.dart';
import 'package:task7/models/keranjang.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Keranjang kamu'),
        backgroundColor: Colors.teal,
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          if (value.isiKeranjang.isEmpty) {
            return const Center(child: Text('Keranjang kamu kosong'));
          }

          return ListView.builder(
            itemCount: value.isiKeranjang.length,
            itemBuilder: (context, index) {
              final barang = value.isiKeranjang[index];

              return ListTile(
                title: Text(barang.nama),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.blueAccent),
                  onPressed: () {
                    context.read<Keranjang>().hapus(barang);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
