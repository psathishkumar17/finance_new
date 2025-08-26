import 'package:finance_care/LocalDb.dart';
import 'package:finance_care/home.dart';
import 'package:flutter/material.dart';

class account extends StatefulWidget {
  const account({super.key});

  @override
  State<account> createState() => _accountState();
}

class _accountState extends State<account> {
  TextEditingController uname = TextEditingController();
  TextEditingController phno = TextEditingController();
  TextEditingController givingamt = TextEditingController();
  TextEditingController confirmamt = TextEditingController();
  TextEditingController interest = TextEditingController();
  TextEditingController givendate = TextEditingController();
  TextEditingController emidate = TextEditingController();
  bool _validatename = false;
  //bool _validatephno = false;
  bool _validategivingamt = false;
  bool _validateconfirmamt = false;
  bool _validateinterest = false;
  bool _validatedate = false;
  bool _validateemidate = false;
  String amt1 = "Giving amount Can't be empty";
  String amt2 = "Confirm amount Can't be empty";
  String amt3 = "Amount does not matched";

  Future<void> selectdate() async {
    DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1970),
        lastDate: DateTime.now(),
    );

    if (picked != null){
      setState(() {
        givendate.text = picked.toString().split(" ")[0];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Home()),
              (Route<dynamic> route) => false, // Remove all previous routes
        );
      },),title: const Text("Finance"),
        backgroundColor: Colors.blue,),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Container(
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Form(
                  child: Column(
                    children: [
                      TextFormField(
                        keyboardType: TextInputType.name,
                        controller: uname,
                        decoration: InputDecoration(
                          labelText: "Username",
                          hintText: "Enter Unique Name",
                          errorText: _validatename ? "Username Can't be empty":null,
                          prefixIcon: const Icon(Icons.account_circle),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 1, 22, 251),
                          hoverColor: Colors.white,
                        ),
                        cursorColor: Colors.green,
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter your username"
                              : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.datetime,
                        controller: phno,
                        decoration: InputDecoration(
                          labelText: "Phone number",
                          hintText: "Enter your Phone no",
                          //errorText: _validatephno ? "Phone number Can't be empty":null,
                          prefixIcon: const Icon(Icons.phone),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 39, 2, 249),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter phone number"
                              : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.datetime,
                        controller: givingamt,
                        decoration: InputDecoration(
                          labelText: "Giving amount",
                          hintText: "Enter giving amount",
                          errorText: _validategivingamt ? amt1:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 36, 2, 255),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please enter amount" : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.datetime,
                        controller: confirmamt,
                        decoration: InputDecoration(
                          labelText: "Re-Enter Giving amount",
                          hintText: "Re-Enter the giving amount",
                          errorText: _validateconfirmamt ? amt2:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 2, 2, 254),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please enter amount" : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        controller: interest,
                        decoration: InputDecoration(
                          labelText: "Interest rate",
                          hintText: "Enter interest rate",
                          errorText: _validateinterest ? "Interest rate Can't be empty":null,
                          prefixIcon: const Icon(Icons.percent),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 55, 1, 252),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please enter interest rate" : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: givendate,
                        decoration: InputDecoration(
                          labelText: "Amount Given Date",
                          hintText: "Enter the amount given date",
                          errorText: _validatedate ? "Date Can't be empty":null,
                          prefixIcon: const Icon(Icons.date_range),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 23, 2, 253),
                        ),
                        readOnly: true,
                        onTap: (){
                          selectdate();
                        },
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please enter amount given Date" : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.datetime,
                        controller: emidate,
                        decoration: InputDecoration(
                          labelText: "EMI Date",
                          hintText: "Enter the EMI date",
                          errorText: _validateemidate ? "Date Can't be empty":null,
                          prefixIcon: const Icon(Icons.date_range),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 23, 2, 253),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please enter EMI Date" : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(onPressed: () async {
                        setState(() {
                          if (phno.text.isEmpty){
                            phno.text = "NA";
                          }
                          //phno.text.isEmpty ? "NA" : phno.text;
                          String _givingamt = givingamt.text.replaceAll(" ", "");
                          String _confirmamt = confirmamt.text.replaceAll(" ", "");

                          uname.text.isEmpty?_validatename=true:_validatename=false;
                          //phno.text.isEmpty?_validatephno=true:_validatephno=false;
                          _givingamt.isEmpty?_validategivingamt=true:_validategivingamt=false;
                          _confirmamt.isEmpty?_validateconfirmamt=true:_validateconfirmamt=false;
                          interest.text.isEmpty?_validateinterest=true:_validateinterest=false;
                          givendate.text.isEmpty?_validatedate=true:_validatedate=false;
                          emidate.text.isEmpty?_validateemidate=true:_validateemidate=false;

                          if(_givingamt != _confirmamt){
                            amt1 = amt3;
                            amt2 = amt3;
                            _validategivingamt = true;
                            _validateconfirmamt = true;
                          }

                        });

                        if(_validatename==false&&/*_validatephno==false&&*/_validategivingamt==false&&_validateconfirmamt==false&&_validateinterest==false&&_validatedate==false&&_validateemidate==false){
                          //Add data to the database
                          var result = await LocalDatabase().addData(name: uname.text,contact: phno.text,givingamt: givingamt.text,int_rate: interest.text,amt_given_date: givendate.text,emi_date: emidate.text,balance: givingamt.text,int_amt: "NA",orig_amt: "NA",payable_date: "NA");
                          //Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
                          Navigator.pop(context,result);
                        }
                        FocusScope.of(context).unfocus();
                      },
                        child:const Text("SUBMIT",style:TextStyle(fontSize: 30),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )),
      ),
    );
  }
}
