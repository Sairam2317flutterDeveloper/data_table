import 'package:data_values/constants/models.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool sort = true;
  List<User> data = List.from(userData);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
        title: Text(
          "Table data",
          style: TextStyle(color: Colors.black, fontSize: 28),
        ),
        centerTitle: true,
      ),
      body: buildUi(),
    );
  }

  Widget buildUi() {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0,top: 15),
      child: SafeArea(
        child: SizedBox.expand(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: Center(
                child: DataTable(
                  headingTextStyle: TextStyle(color: Colors.white),
                  headingRowColor: MaterialStateProperty.all(Colors.cyan),
                  horizontalMargin: 30,
                  border: TableBorder.all(),
                  showBottomBorder: true,
                  columns: _createColumns(),
                  rows: _creatRowData(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<DataColumn> _createColumns() {
    return [
      DataColumn(label: Text("Id", style: TextStyle(fontSize: 18))),
      DataColumn(
        label: Text("Name", style: TextStyle(fontSize: 18)),
        onSort: (ColumnIndex, _) {
          setState(() {
            if (sort) {
              data.sort((a, b) => a.name.compareTo(b.name));
            } else {
              data.sort((a, b) => b.name.compareTo(a.name));
            }
            sort = !sort;
          });
        },
      ),
      DataColumn(label: Text("Chain", style: TextStyle(fontSize: 18))),
      DataColumn(
        label: Text("Price", style: TextStyle(fontSize: 18)),
        onSort: (ColumnIndex, _) {
          setState(() {
            if (sort) {
              data.sort((a, b) => a.price.compareTo(b.price));
            } else {
              data.sort((a, b) => b.price.compareTo(a.price));
            }
            sort = !sort;
          });
        },
      ),
      DataColumn(
        label: Text("24H change", style: TextStyle(fontSize: 18)),
        onSort: (ColumnIndex, _) {
          setState(() {
            if (sort) {
              data.sort((a, b) => a.change24.compareTo(b.change24));
            } else {
              data.sort((a, b) => b.change24.compareTo(a.change24));
            }
            sort = !sort;
          });
        },
      ),
    ];
  }

  List<DataRow> _creatRowData() {
    return data.map((coin) {
      return DataRow(
        cells: [
          DataCell(Text(coin.id.toString(), style: TextStyle(fontSize: 16))),
          DataCell(Text(coin.name, style: TextStyle(fontSize: 16))),
          DataCell(Text(coin.chainName, style: TextStyle(fontSize: 16))),
          DataCell(Text(coin.price.toString(), style: TextStyle(fontSize: 16))),
          DataCell(
            Text(
              coin.change24.toString(),
              style: TextStyle(
                color: coin.change24 <= 0 ? Colors.red : Colors.green,
                fontSize: 16,
              ),
            ),
          ),
        ],
      );
    }).toList();
  }
}
