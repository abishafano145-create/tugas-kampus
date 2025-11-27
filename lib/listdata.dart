import 'package:aplikasi_uts/detail_page.dart';
import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  ListPage({super.key});

final List<String> items = [
  'teknik informatika',
  'teknik sipil',
  'sistem operasi',
  'manajemen',
  'kehutanan',
  'kelautan',
  'elektro',
  'pertanian',
  'hukum',
  'akuntasi',
  'dkv',
  'kesehatan',
  'nerse',
  'tata boga',
  'tata busana',
  'biologi',
  'game dev',

];

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('list data'),), body: ListView.builder(
      itemCount: items.length,
      itemBuilder: (context,index){
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/avatar.png'),
          ),
          title: Text(items[index]),
          subtitle: Text('subtitle ${items[index]}'),
          onTap: () {
           Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(prodi: items[index]),));
          },
          trailing: Text("view"),
        );
      }),);
  }
}
