import 'package:finance_care/LocalDb.dart';
import 'package:finance_care/account.dart';
import 'package:finance_care/account_edit.dart';
import 'package:finance_care/open_pdf.dart';
import 'package:finance_care/payable.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  List memberlist = [];
  bool pref_area = false;
  TextEditingController search_text = TextEditingController();
  List<Map<String, dynamic>> _foundusers = [];
  var nav_id;
  int _selectedIndex = 0;
  bool onbottom_select = false;
  bool avail_users = true;

  FocusNode focusNode = FocusNode();

  getdata() async {
    var result = await LocalDatabase().readalldata();
    _showsnakmessage(result);
    setState(() {
      memberlist = wholedatalist;
      if( memberlist.length == 0){
        avail_users = false;
      }
      memberlist.forEach((element) async {
        if(element["balance"]=='0') {
          await LocalDatabase().deletedata(id: element["id"]);
          getdata();
        }
      });
    });
  }

  getsearchlist() async {
    await LocalDatabase().readalldata();
    setState(() {
      _foundusers = wholedatalist.cast<Map<String, dynamic>>().toList();
    });
  }

  void _runfilter(String enterkeyboard) {
    List<Map<String, dynamic>> results = [];
    if (enterkeyboard.isEmpty){
      results = memberlist.cast<Map<String, dynamic>>().toList();
    }
    else{
      results = memberlist.where((user) => user["emi_date"].toLowerCase().contains(enterkeyboard.toLowerCase())).cast<Map<String, dynamic>>().toList();
    }
    setState(() {
      _foundusers = results;
    });
  }

  @override
  void initState() {
    getdata();
    getsearchlist();
    super.initState();
  }

  _showsnakmessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 500),
          width: 280.0,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        )
    );
  }

  _setappbar() {
    if (pref_area == false){
      return AppBar(
        leading: const Icon(Icons.menu),
        title: const Text("Finance"),
        backgroundColor: const Color.fromARGB(255, 179, 245, 113),
        actions: [
          const IconButton(
            onPressed: _createpdf,
            icon: Icon(Icons.picture_as_pdf),
          ),
          IconButton(
              onPressed: (){
                setState(() {
                  pref_area = true;
                });
              },
              icon: const Icon(Icons.search)
          ),
        ],
      );
    }
    else{
      return AppBar(
        backgroundColor: const Color.fromARGB(255, 179, 245, 113),
        flexibleSpace: TextFormField(
          autofocus: true,
          keyboardType: TextInputType.datetime,
          controller: search_text,
          decoration: InputDecoration(
              border: InputBorder.none,
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Color.fromARGB(255, 179, 245, 113)),
              ),
              hintText: "Search emi date...",
              prefixIcon: IconButton(
                onPressed: (){
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                        (Route<dynamic> route) => false, // Remove all previous routes
                  );
                },
                icon: const Icon(Icons.arrow_back),
              ),
              suffixIcon: IconButton(
                onPressed: (){
                  search_text.text = "";
                  getsearchlist();
                },
                icon: const Icon(Icons.clear),
              )
          ),

          onChanged: (value) => _runfilter(value),
        ),
      );
    }
  }

  void _onItemTapped(int index) async{
    if (index == 0){
      memberlist.forEach((element) {
        if (element['id']==nav_id){
          Navigator.push(context, MaterialPageRoute(builder: (context) => accountedit(memberlist: element))).then((value) {
            if (value != null) {
              //getdata();
              _showsnakmessage(value);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
                    (Route<dynamic> route) => false, // Remove all previous routes
              );
            }
          });
        }
      });
    }
    else if(index == 1){
      showDialog(
          context: context,
          builder: (BuildContext context){
            return AlertDialog(
              title: Text("Do you want to continue to delete?",style: TextStyle(fontSize: 15),),
              actions: [
                ElevatedButton(
                    onPressed: () async {
                      await LocalDatabase().deletedata(id: nav_id);
                      _showsnakmessage("Member was successfully deleted");
                      //getdata();
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const Home()),
                            (Route<dynamic> route) => false, // Remove all previous routes
                      );
                    },
                    child: Text("Delete"),
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                )
              ],
            );
          });
      getdata();
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: (){
          setState(() {
            onbottom_select = false;
          });
        },
        behavior: HitTestBehavior.opaque,
        child: Scaffold(
          appBar: _setappbar(),

          body:avail_users ? SingleChildScrollView(
            child:Column(
              children: [
                ListView.separated(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  shrinkWrap: true,
                  controller: ScrollController(),
                  //itemCount: memberlist.length,
                  itemCount: _foundusers.length,

                  itemBuilder: (context, index){
                    return ListTile(
                      //title: Text(memberlist[index]['name']),
                      //trailing: Text(memberlist[index]['balance']),
                      leading: const Icon(Icons.account_circle),
                      title: Text(_foundusers[index]['name'] + " - " + _foundusers[index]['balance']),
                      trailing: Text(_foundusers[index]['emi_date'],style: const TextStyle(fontSize: 15),),
                      contentPadding: const EdgeInsets.all(15),
                      tileColor: const Color.fromARGB(255, 92, 255, 241),
                      enabled: _foundusers[index]['balance']=='0'?false:true,
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> payable(memberlist: _foundusers[index]))).then((value) {
                          if (value != null) {
                            //getdata();
                            _showsnakmessage(value);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => const Home()),
                                  (Route<dynamic> route) => false, // Remove all previous routes
                            );
                          }
                        });
                      },
                      onLongPress: (){
                        setState(() {
                          nav_id = _foundusers[index]['id'];
                          onbottom_select = true;
                        });
                        /*Navigator.push(context, MaterialPageRoute(builder: (context) => accountedit(memberlist: _foundusers[index]))).then((value) {
                          if (value != null) {
                            //getdata();
                            _showsnakmessage(value);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => const Home()),
                                  (Route<dynamic> route) => false, // Remove all previous routes
                            );
                          }
                        });*/
                      },
                    );
                  }, separatorBuilder: (BuildContext context, int index)=> const SizedBox(height: 10,),
                ),
              ],
            ),
          ) : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(child: Text("Currently, none of the members will pay you",style: TextStyle(fontSize: 16),)),
            ],
          ),
          floatingActionButtonLocation:FloatingActionButtonLocation.centerFloat,
          floatingActionButton: FloatingActionButton(backgroundColor:Colors.blue,child:const Icon(Icons.add),onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => const account())).then((value) {
              if (value != null){
                //getdata();
                _showsnakmessage(value);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const Home()),
                      (Route<dynamic> route) => false, // Remove all previous routes
                );
              }
            });
          }),
          bottomNavigationBar: onbottom_select ? BottomNavigationBar(
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.edit),
                label: "Edit",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.delete),
                label: "Delete",
              )
            ],

            type: BottomNavigationBarType.fixed,
            iconSize: 20,
            elevation: 5,
            backgroundColor: Colors.white60,
            selectedItemColor: Colors.teal,
            unselectedItemColor: Colors.deepOrangeAccent,
            onTap: _onItemTapped,
            currentIndex: _selectedIndex,
          )
          : null,
        ),
      ),
    );
  }
}

Future <void> _createpdf() async {
  PdfDocument document = PdfDocument();
  //final page = document.pages.add();
  //page.graphics.drawString("This is the pdf to list the customers in our finance app", PdfStandardFont(PdfFontFamily.helvetica, 12));

  PdfGrid grid = PdfGrid();
  grid.style = PdfGridStyle(
    font: PdfStandardFont(PdfFontFamily.helvetica,12),
    cellPadding: PdfPaddings(left: 3, right: 4, top: 6, bottom: 2),
  );

  grid.columns.add(count: 7);
  grid.headers.add(1);

  PdfGridRow header = grid.headers[0];
  header.cells[0].value = "Name";
  header.cells[1].value = "Given Date";
  header.cells[2].value = "Given Amount";
  header.cells[3].value = "Interest Given Date";
  header.cells[4].value = "Original Amount";
  header.cells[5].value = "Interest Amount";
  header.cells[6].value = "Current Balance";

  wholedatalist.forEach((element) async{
    PdfGridRow row = grid.rows.add();
    row.cells[0].value = element["name"];
    row.cells[1].value = element["amt_given_date"];
    row.cells[2].value = element["givingamt"];
    row.cells[3].value = element["payable_date"];
    row.cells[4].value = element["orig_amt"];
    row.cells[5].value = element["int_amt"];
    row.cells[6].value = element["balance"];
  });

  //page.graphics.drawString("This is the pdf to list the customers in our finance app", PdfStandardFont(PdfFontFamily.helvetica, 12));
  grid.draw(page: document.pages.add(),bounds: const Rect.fromLTWH(0, 0, 0, 0));
  List<int> bytes = await document.save();
  document.dispose();

  saveandlaunch(bytes, "finance_pdf.pdf");
}