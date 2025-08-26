import 'package:finance_care/LocalDb.dart';
import 'package:finance_care/home.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class accountedit extends StatefulWidget {
  const accountedit({super.key, required this.memberlist});
  final memberlist;

  @override
  State<accountedit> createState() => _accounteditState();
}

class _accounteditState extends State<accountedit> {
  String amt1 = "Original amount Can't be empty";
  String amt2 = "Confirm Original amount Can't be empty";
  String amt3 = "Interest amount Can't be empty";
  String amt4 = "Confirm Interest amount Can't be empty";
  String amt5 = "Amount does not matched";
  String amt6 = "Interest given Date Can't be empty";
  bool _validateintamt = false;
  bool _validateint_confirmamt = false;
  bool _validateorigamt = false;
  bool _validateorig_confirmamt = false;
  bool _validateint_date = false;
  TextEditingController pay_date = TextEditingController();
  TextEditingController int_amt = TextEditingController();
  TextEditingController int_confirm_amt = TextEditingController();
  TextEditingController orig_amt = TextEditingController();
  TextEditingController orig_confirm_amt = TextEditingController();
  TextEditingController bal_amt = TextEditingController();
  String Interest_amt = "";
  TextEditingController uname = TextEditingController();
  TextEditingController phno = TextEditingController();
  TextEditingController givingamt = TextEditingController();
  TextEditingController confirmamt = TextEditingController();
  TextEditingController interest = TextEditingController();
  TextEditingController givendate = TextEditingController();
  TextEditingController emidate = TextEditingController();
  bool _validatename = false;
  // bool _validatephno = false;
  bool _validategivingamt = false;
  bool _validateconfirmamt = false;
  bool _validateinterest = false;
  bool _validatedate = false;
  bool _validateemidate = false;
  bool _validatebal = false;
  String amt7 = "Giving amount Can't be empty";
  String amt8 = "Confirm amount Can't be empty";
  String amt9 = "Amount does not matched";
  String amt10 = "Balance Can't be empty";
  bool date_enabled = false;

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

  Future<void> selectintDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );

    if (picked != null){
      setState(() {
        pay_date.text = picked.toString().split(" ")[0];
      });
    }
  }

  @override
  void initState() {
    setState(() {
      uname.text = widget.memberlist['name'];
      phno.text = widget.memberlist['contact'];
      givingamt.text = widget.memberlist['givingamt'];
      interest.text = widget.memberlist['int_rate'];
      givendate.text = widget.memberlist['amt_given_date'];
      emidate.text = widget.memberlist['emi_date'];
      pay_date.text = widget.memberlist['payable_date'];
      int_amt.text = widget.memberlist['int_amt'];
      orig_amt.text = widget.memberlist['orig_amt'];
      bal_amt.text = widget.memberlist['balance'];
    });
    super.initState();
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
                          errorText: _validategivingamt ? amt7:null,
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
                          errorText: _validateconfirmamt ? amt8:null,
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
                      const SizedBox(height: 20,),
                      TextFormField(
                        controller: pay_date,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          labelText: "Interest given date",
                          hintText: "Enter the Interest given date",
                          errorText: _validateint_date ?amt6:null,
                          prefixIcon: const Icon(Icons.calendar_today),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 39, 2, 249),
                        ),
                        readOnly: date_enabled,
                        onTap: (){
                          if(pay_date.text!="NA"){
                            setState(() {
                              date_enabled = true;
                            });
                            selectintDate();
                          }
                        },
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter Interest given  date"
                              : null;
                        },
                      ),
                      const SizedBox(height: 20,),
                      TextFormField(
                        keyboardType: date_enabled?TextInputType.datetime:TextInputType.name,
                        controller: int_amt,
                        decoration: InputDecoration(
                          labelText: "Interest Amount",
                          hintText: "Enter the Interest Amount",
                          errorText: _validateintamt ? amt3:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 39, 2, 249),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter Interest Amount"
                              : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: date_enabled?TextInputType.datetime:TextInputType.name,
                        controller: int_confirm_amt,
                        decoration: InputDecoration(
                          labelText: "Re-Enter Interest Amount",
                          hintText: "Re-Enter Interest Amount",
                          errorText: _validateint_confirmamt ? amt4:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 36, 2, 255),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please Re-Enter Interest Amount" : null;
                        },
                      ),
                      const SizedBox(height: 20,),
                      TextFormField(
                        keyboardType: date_enabled?TextInputType.datetime:TextInputType.name,
                        controller: orig_amt,
                        decoration: InputDecoration(
                          labelText: "Original Amount",
                          hintText: "Enter the original Amount",
                          errorText: _validateorigamt ? amt1:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 39, 2, 249),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty
                              ? "Please enter original Amount"
                              : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: date_enabled?TextInputType.datetime:TextInputType.name,
                        controller: orig_confirm_amt,
                        decoration: InputDecoration(
                          labelText: "Re-Enter original Amount",
                          hintText: "Re-Enter original Amount",
                          errorText: _validateorig_confirmamt ? amt2:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 36, 2, 255),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Please Re-Enter original Amount" : null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.datetime,
                        controller: bal_amt,
                        decoration: InputDecoration(
                          labelText: "Enter Balance Amount",
                          hintText: "Enter Balance Amount",
                          errorText: _validatebal ? amt10:null,
                          prefixIcon: const Icon(Icons.money),
                          border: const OutlineInputBorder(),
                          prefixIconColor: const Color.fromARGB(255, 36, 2, 255),
                        ),
                        onChanged: (String value) {},
                        validator: (value) {
                          return value!.isEmpty ? "Enter balance Amount" : null;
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

                          String _int_amt = int_amt.text.replaceAll(" ", "");
                          String _int_confirm_amt = int_confirm_amt.text.replaceAll(" ", "");
                          _int_amt.isEmpty? _validateintamt = true: _validateintamt = false;
                          _int_confirm_amt.isEmpty? _validateint_confirmamt = true: _validateint_confirmamt = false;

                          String _orig_amt = orig_amt.text.replaceAll(" ", "");
                          String _orig_confirm_amt = orig_confirm_amt.text.replaceAll(" ", "");
                          _orig_amt.isEmpty? _validateorigamt = true: _validateorigamt = false;
                          _orig_confirm_amt.isEmpty? _validateorig_confirmamt = true: _validateorig_confirmamt = false;

                          pay_date.text.isEmpty?_validateint_date=true:_validateint_date=false;

                          uname.text.isEmpty?_validatename=true:_validatename=false;
                          //phno.text.isEmpty?_validatephno=true:_validatephno=false;
                          _givingamt.isEmpty?_validategivingamt=true:_validategivingamt=false;
                          _confirmamt.isEmpty?_validateconfirmamt=true:_validateconfirmamt=false;
                          interest.text.isEmpty?_validateinterest=true:_validateinterest=false;
                          givendate.text.isEmpty?_validatedate=true:_validatedate=false;
                          emidate.text.isEmpty?_validateemidate=true:_validateemidate=false;

                          if(_int_amt != _int_confirm_amt){
                            amt3 = amt5;
                            amt4 = amt5;
                            _validateint_confirmamt = true;
                            _validateintamt = true;
                          }

                          if(_orig_amt != _orig_confirm_amt){
                            amt1 = amt5;
                            amt2 = amt5;
                            _validateorig_confirmamt = true;
                            _validateorigamt = true;
                          }

                          if(_givingamt != _confirmamt){
                            amt7 = amt9;
                            amt8 = amt9;
                            _validategivingamt = true;
                            _validateconfirmamt = true;
                          }

                          if(bal_amt.text.isEmpty){
                            _validatebal = true;
                          }

                          if(int.parse(bal_amt.text) > int.parse(_givingamt)){
                            _validatebal = true;
                            amt10 = "Balance Can't be greater than Given amount";
                          }

                        });

                        if(_validatename==false&&/*_validatephno==false&&*/_validategivingamt==false&&_validateconfirmamt==false&&_validateinterest==false&&_validatedate==false&&_validateemidate==false&&_validateint_date==false&&_validateintamt==false&&_validateint_confirmamt==false&&_validateorigamt==false&&_validateorig_confirmamt==false){
                          //Add data to the database
                          var result = await LocalDatabase().updatedata(name: uname.text,contact: phno.text,givingamt: givingamt.text,int_rate: interest.text,amt_given_date: givendate.text,emi_date: emidate.text,balance: bal_amt.text,int_amt: int_amt.text,orig_amt: orig_amt.text,payable_date: pay_date.text,id: widget.memberlist['id']);
                          //Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
                          Navigator.pop(context,result);
                        }
                        FocusScope.of(context).unfocus();
                      },
                        child:const Text("UPDATE",style:TextStyle(fontSize: 30),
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
