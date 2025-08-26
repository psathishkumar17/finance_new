import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Database? _database;
List wholedatalist = [];

class LocalDatabase {
  Future get database async {
    if (_database!=null) return _database;
    _database = await _initializedDB('Finance.db');
    return _database;
  }

  Future _initializedDB(String filepath) async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath,filepath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE IF NOT EXISTS members (id INTEGER PRIMARY KEY, name TEXT, contact TEXT, givingamt TEXT, int_rate TEXT, balance TEXT, orig_amt TEXT, int_amt TEXT, payable_date DATE, emi_date TEXT, amt_given_date DATE)''');
  }

  Future addData({name,contact,givingamt,int_rate,balance,orig_amt,int_amt,payable_date,emi_date,amt_given_date}) async {
    final db = await database;
    await db.insert("members",{"name":name,"contact":contact,"givingamt":givingamt,"int_rate":int_rate,"balance":balance,"orig_amt":orig_amt,"int_amt":int_amt,"payable_date":payable_date,"emi_date":emi_date,"amt_given_date":amt_given_date});
    return 'Members added successfully';
  }

  Future readalldata() async {
    final db = await database;
    final alldata = await db!.rawQuery("Select * from members");
    wholedatalist = alldata;
    return "Successfully read the members";
  }

  Future updatedata({name,contact,givingamt,int_rate,balance,orig_amt,int_amt,payable_date,emi_date,amt_given_date,id}) async {
    final db = await database;
    await db.rawUpdate('''UPDATE members SET name = ?,contact = ?,givingamt = ?,int_rate = ?,balance = ?,orig_amt = ?,int_amt = ?,payable_date = ?,emi_date = ?,amt_given_date = ? WHERE id = ?''',[name,contact,givingamt,int_rate,balance,orig_amt,int_amt,payable_date,emi_date,amt_given_date,id]);
    return "Updated successfully";
  }

  Future deletedata({id}) async {
    final db = await database;
    await db!.delete("members",where: 'id = ?', whereArgs: [id]);
    return "Member was deleted";
  }
}