import 'package:finance_care/LocalDb.dart';
import 'package:finance_care/home.dart';
import 'package:flutter/material.dart';

class payable extends StatefulWidget {
  const payable({super.key, required this.memberlist});
  final  memberlist;

  @override
  State<payable> createState() => _payableState();
}

class _payableState extends State<payable> {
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
  String Interest_amt = "";

  Future<void> update(int show_bal) async{
    var result = await LocalDatabase().updatedata(name: widget.memberlist['name'], contact: widget.memberlist['contact'], givingamt: widget.memberlist['givingamt'], int_rate: widget.memberlist['int_rate'], balance: show_bal, orig_amt: orig_amt.text, int_amt: int_amt.text, payable_date: pay_date.text, emi_date: widget.memberlist['emi_date'], amt_given_date: widget.memberlist['amt_given_date'], id: widget.memberlist['id']);
    return result;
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
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar:AppBar(leading: IconButton(icon: const Icon(Icons.arrow_back),onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const Home()),
                (Route<dynamic> route) => false, // Remove all previous routes
          );
        },),title: const Text("Finance"),backgroundColor:Colors.blue,),
        body:SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Container(
                color:const Color.fromARGB(96, 135, 207, 240),
                alignment: Alignment.topCenter,
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.account_circle_rounded,size:150 ,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Name:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Phone number:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Given amount:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Interest rate:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Balance",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Given date:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("EMI date",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Last Int. Amt:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Last Orig. Amt:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                            Text("Last Paid date:",style:TextStyle(fontSize: 15)),
                            SizedBox(height: 20,),
                          ],
                        ),
                        const SizedBox(width: 80,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(widget.memberlist['name'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['contact'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['givingamt'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['int_rate'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['balance'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['amt_given_date'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['emi_date'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['int_amt'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['orig_amt'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                            Text(widget.memberlist['payable_date'],style:const TextStyle(fontSize: 15)),
                            const SizedBox(height: 20,),
                          ],
                        ),

                      ],
                    ),
                    const SizedBox(height: 20,),
                    TextFormField(
                            controller: pay_date,
                            decoration: InputDecoration(
                              labelText: "Interest given date",
                              hintText: "Enter the Interest given date",
                              errorText: _validateint_date ?amt6:null,
                              prefixIcon: const Icon(Icons.calendar_today),
                              border: const OutlineInputBorder(),
                              prefixIconColor: const Color.fromARGB(255, 39, 2, 249),
                            ),
                            readOnly: true,
                            onTap: (){
                              selectintDate();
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
                            keyboardType: TextInputType.datetime,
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
                            keyboardType: TextInputType.datetime,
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
                            keyboardType: TextInputType.datetime,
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
                            keyboardType: TextInputType.datetime,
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
                    Center(
                      child: ElevatedButton(onPressed: () async {
                        setState(()  {
                          String _int_amt = int_amt.text.replaceAll(" ", "");
                          String _int_confirm_amt = int_confirm_amt.text.replaceAll(" ", "");
                          _int_amt.isEmpty? _validateintamt = true: _validateintamt = false;
                          _int_confirm_amt.isEmpty? _validateint_confirmamt = true: _validateint_confirmamt = false;

                          String _orig_amt = orig_amt.text.replaceAll(" ", "");
                          String _orig_confirm_amt = orig_confirm_amt.text.replaceAll(" ", "");
                          _orig_amt.isEmpty? _validateorigamt = true: _validateorigamt = false;
                          _orig_confirm_amt.isEmpty? _validateorig_confirmamt = true: _validateorig_confirmamt = false;

                          pay_date.text.isEmpty?_validateint_date=true:_validateint_date=false;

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

                          if (_validateint_date==false&&_validateintamt==false&&_validateint_confirmamt==false&&_validateorigamt==false&&_validateorig_confirmamt==false) {
                            var show_bal = (int.parse(widget.memberlist['balance'])-int.parse(_orig_confirm_amt));
                            var result = update(show_bal);
                            Navigator.pop(context,result);
                          }
                        });
                        FocusScope.of(context).unfocus();
                      }, child:const Text("SUBMIT",style:TextStyle(fontSize: 25),),
                      ),
                    ),
                  ],
                )
            ),
          ),
        ),
      ),
    );
  }
}