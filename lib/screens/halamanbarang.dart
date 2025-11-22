import 'package:flutter/material.dart';
import 'package:task7/models/barang.dart';
import 'package:task7/models/keranjang.dart';
import 'package:task7/screens/halamankeranjang.dart';
import 'package:provider/provider.dart';

class HalamanBarang extends StatelessWidget {
  const HalamanBarang({super.key});

  @override
  Widget build(BuildContext context) {
    // Barang? barang;
    // final barang = Barang("nama");
    final List<Barang> listBarang = [
    Barang('Sendal'),
    Barang('Sepatu'),
    Barang('Kaus kaki'),
    Barang('Sabuk'),
    Barang('Dasi'),
    Barang('Topi'),
  ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Data Barang Gilang'),
        backgroundColor: Colors.teal,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Consumer<Keranjang>(
              builder: (context, value, child) {
                return Badge(
                  label: Text('${value.totalIsi}'),
                  isLabelVisible: value.totalIsi > 0,
                  child:IconButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HalamanKeranjang(),)
                      );
                    }, 
                    icon: Icon(Icons.shopping_basket)
                  ),
                );
              },
            ),
          )
        ],
      ) ,
      body: ListView.builder(

        itemCount: listBarang.length,
        itemBuilder: (context, index) {
          final bar = listBarang[index];
          return ListTile(
            title: Text(bar.nama),
            trailing: IconButton(
              onPressed: (){
                Provider.of<Keranjang>(context, listen: false).tambah(bar);
              }, 
              icon: Icon(Icons.add)
            
            ),
          );
        },
      ),
    );
  }
}