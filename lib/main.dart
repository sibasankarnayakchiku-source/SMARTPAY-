// ===== IMPORTS =====

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'firebase_options.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

String currentUser = "";
String currentUserName = "";

// ===== MAIN =====

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const SmartPay());
}

// ================= ROOT =================

class SmartPay extends StatelessWidget {
  const SmartPay({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartPay AI',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const LoginPage(),
    );
  }
}

// ================= LOGIN =================

// ================= LOGIN =================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pass = TextEditingController();


void login() async {
  if (email.text.isEmpty || pass.text.isEmpty) return;

  currentUser = email.text.trim();

  var doc = await FirebaseFirestore.instance
    .collection("users")
    .doc(currentUser)
    .get();

currentUserName = doc.data()?['name'] ?? "User";

  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Login",
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, animation, secondaryAnimation) {
      return const SizedBox();
    },

    
    transitionBuilder: (context, animation, secondaryAnimation, child) {

      final scale = CurvedAnimation(
        parent: animation,
        curve: Curves.elasticOut,
      );

      return ScaleTransition(
        scale: scale,
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 300,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                  )
                ],
              ),
              

              
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text("🚀", style: TextStyle(fontSize: 60)),

                  const SizedBox(height: 10),

                  const Text(
                    "Login Successful 💜",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Welcome back to SmartPay AI ✨",
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // close popup

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SalaryPage()),
                      );
                    },
                    child: const Text("Continue"),
                  )

                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(mainAxisSize: MainAxisSize.min, children: [

            const Text(
              "SmartPay AI",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(controller: email, decoration: input("Email")),

            const SizedBox(height: 12),

            TextField(controller: pass, decoration: input("Password")),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: login, child: const Text("Login")),

            const SizedBox(height: 10),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreateAccountPage()),
                );
              },
              child: const Text("Create Account"),
            ),

          ]),
        ),
      ),
    );
  }
}

// ================= CREATE ACCOUNT =================

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final name = TextEditingController();
  final email = TextEditingController();

 void create() async {

  if (name.text.isEmpty || email.text.isEmpty) return;

  String newUserEmail = email.text.trim();

  await FirebaseFirestore.instance
      .collection("users")
      .doc(newUserEmail)
      .set({
    "name": name.text,
    "email": newUserEmail,
  });

  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Success",
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, animation, secondaryAnimation) {
      return const SizedBox();
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {

      final scale = CurvedAnimation(
        parent: animation,
        curve: Curves.elasticOut,
      );

      return ScaleTransition(
        scale: scale,
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 300,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  const Text("🎉", style: TextStyle(fontSize: 60)),

                  const SizedBox(height: 10),

                  const Text(
                    "Yaa! Account Created 💜",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "You're now part of SmartPay AI 🚀",
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // close popup
                      Navigator.pop(context); // back to login
                    },
                    child: const Text("Go to Login"),
                  )

                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: input("Name")),
            const SizedBox(height: 12),
            TextField(controller: email, decoration: input("Email")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: create, child: const Text("Create Account")),
          ],
        ),
      ),
    );
  }
}


// ================= SALARY PAGE =================

// ================= SALARY PAGE =================

class SalaryPage extends StatefulWidget {
  const SalaryPage({super.key});

  @override
  State<SalaryPage> createState() => _SalaryPageState();
}

class _SalaryPageState extends State<SalaryPage> {
  final salary = TextEditingController();

  void saveSalary() async {

    if (salary.text.isEmpty) return;

    await FirebaseFirestore.instance
        .collection("users")
        .doc(currentUser)
        .collection("meta")
        .doc("salary")
        .set({
      "amount": double.tryParse(salary.text) ?? 0,
    });

    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const Dashboard()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Enter Your Monthly Salary",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: salary,
                keyboardType: TextInputType.number,
                decoration: input("Enter Salary"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveSalary,
                child: const Text("Continue"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ================= DASHBOARD =================
/// ================= DASHBOARD =================

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  double totalExpense = 0;
  double salary = 0;

  IconData getIcon(String category) {
    category = category.toLowerCase();

    if (category.contains("food") || category.contains("meal")) return Icons.fastfood;
    if (category.contains("rent") || category.contains("house")) return Icons.home;
    if (category.contains("transport") || category.contains("bus") || category.contains("train")) return Icons.directions_car;
    if (category.contains("shopping") || category.contains("cloth")) return Icons.shopping_bag;
    if (category.contains("medicine") || category.contains("hospital")) return Icons.local_hospital;
    if (category.contains("recharge") || category.contains("internet")) return Icons.phone_android;

    return Icons.payments;
  }

  @override
  void initState() {
    super.initState();
    loadSalary();
  }

  void loadSalary() async {
    if(currentUser.isEmpty) return;

    var doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(currentUser)
        .collection("meta")
        .doc("salary")
        .get();

    setState(() => salary = doc.data()?['amount'] ?? 0);
  }

  void addExpense() {
    showModalBottomSheet(
      context: context,
      builder: (_) => AddExpense(onSaved: () => setState(() {})),
    );
  }

  @override
  Widget build(BuildContext context) {

    if(currentUser.isEmpty){
      return const Scaffold(body: Center(child: Text("Please login again")));
    }

    return Scaffold(

      appBar: AppBar(
       title: Text("👋 Hi $currentUserName"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              currentUser = "";
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          )
        ],
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [

          FloatingActionButton(
            heroTag: "add",
            child: const Icon(Icons.add),
            onPressed: addExpense,
          ),

          const SizedBox(width: 15),

          FloatingActionButton(
            heroTag: "scan",
            child: const Icon(Icons.qr_code_scanner),
            onPressed: (){
              Navigator.push(context,
                  MaterialPageRoute(builder:(_)=>const ScanPayPage()));
            },
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (i) {
          if (i == 1) Navigator.push(context, MaterialPageRoute(builder: (_) => const AnalyticsPage()));
          if (i == 2) Navigator.push(context, MaterialPageRoute(builder: (_) => const AIPage()));
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: "Analytics"),
          BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: "AI"),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(children: [

          Container(
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF1E293B)]),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
            ),
            child: Column(children: [
              const Text("SmartPay AI", style: TextStyle(color: Colors.white, fontSize: 22)),
              Text("₹ ${salary.toStringAsFixed(0)}", style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
              Text("Balance ₹ ${(salary - totalExpense).toStringAsFixed(0)}", style: const TextStyle(color: Colors.green)),
            ]),
          ),

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder:(_)=>const ScanPayPage()));
                },
                child: const Column(children: [
                  CircleAvatar(radius: 25, child: Icon(Icons.qr_code_scanner)),
                  SizedBox(height:5),
                  Text("Scan")
                ]),
              ),

              GestureDetector(
                onTap: addExpense,
                child: const Column(children: [
                  CircleAvatar(radius: 25, child: Icon(Icons.add)),
                  SizedBox(height:5),
                  Text("Add")
                ]),
              ),

              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder:(_)=>const HistoryPage()));
                },
                child: const Column(children: [
                  CircleAvatar(radius: 25, child: Icon(Icons.history)),
                  SizedBox(height:5),
                  Text("History")
                ]),
              ),
            ]),
          ),

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Builder(builder: (_) {

                  double spentPercent = salary == 0 ? 0 : (totalExpense / salary) * 100;
                  double saved = salary - totalExpense;

                  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text("📊 Monthly Summary", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("💸 Spent: ₹${totalExpense.toInt()}"),
                    Text("💰 Saved: ₹${saved.toInt()}"),
                    Text("📈 Used: ${spentPercent.toStringAsFixed(1)}%"),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: spentPercent / 100),
                  ]);
                }),
              ),
            ),
          ),

          const SizedBox(height: 10),

          StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("users")
                .doc(currentUser)
                .collection("expenses")
                .snapshots(),

            builder: (_, snap) {

              if (!snap.hasData) return const Center(child: CircularProgressIndicator());

              totalExpense = 0;
              for (var d in snap.data!.docs) {
                totalExpense += (d['amount'] ?? 0);
              }

              return ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: snap.data!.docs.map((e) {

                  DateTime dt = e['date'] is Timestamp ? e['date'].toDate() : DateTime.now();

                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: CircleAvatar(child: Icon(getIcon(e['category']))),
                      title: Text(e['category']),
                      subtitle: Text("${dt.day}/${dt.month}/${dt.year}"),
                      trailing: Text("₹${e['amount']}"),
                    ),
                  );
                }).toList(),
              );
            },
          ),

        ]),
      ),
    );
  }
}



// ================= ADD EXPENSE =================

class AddExpense extends StatefulWidget {
  final VoidCallback onSaved;
  const AddExpense({required this.onSaved, super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  final amount = TextEditingController();
  final category = TextEditingController();
  DateTime selected = DateTime.now();

  void save() async {
  if (amount.text.isEmpty || category.text.isEmpty) return;

  await FirebaseFirestore.instance
    .collection("users")
    .doc(currentUser)
    .collection("expenses")
    .add({

    "amount": double.tryParse(amount.text) ?? 0,
    "category": category.text,
    "date": Timestamp.fromDate(selected), // ✅ REAL DATE
  });

  widget.onSaved();
  Navigator.pop(context);
}

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: amount, decoration: input("Amount")),
          TextField(controller: category, decoration: input("Category")),
          TextButton(
onPressed: () async {
final picked = await showDatePicker(
context: context,
initialDate: selected,
firstDate: DateTime(2022),
lastDate: DateTime.now(),
);

if (picked != null) setState(() => selected = picked);
},
child: Text("Pick Date: ${selected.day}/${selected.month}/${selected.year}")
),


          ElevatedButton(onPressed: save, child: const Text("Save"))
        ]));
  }
}

// ================= ANALYTICS =================

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Analytics")),
        body: StreamBuilder(
            stream: FirebaseFirestore.instance
    .collection("users")
    .doc(currentUser)
    .collection("expenses")
    .snapshots(),

            builder: (_, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());

              Map<String, double> data = {};

              for (var d in snap.data!.docs) {
                data[d['category']] =
                    (data[d['category']] ?? 0) + d['amount'];
              }

              return PieChart(PieChartData(sections: data.entries.map((e) {
                return PieChartSectionData(
                    value: e.value,
                    title: e.key,
                    color: Colors.primaries[data.keys.toList().indexOf(e.key)%Colors.primaries.length]);
              }).toList()));
            }));
  }
}

// ================= AI PAGE =================

class AIPage extends StatefulWidget {
  const AIPage({super.key});

  @override
  State<AIPage> createState() => _AIPageState();
}

class _AIPageState extends State<AIPage> {

  final category = TextEditingController();
  final amount = TextEditingController();

  final goalName = TextEditingController();
  final goalAmount = TextEditingController();
  final goalDuration = TextEditingController();

  String goalMode = "Monthly";

  String f1="",f2="",f3="",f4="",f5="";

  double aiSalary = 0;
  double aiTotalExpense = 0;

  Map<String,double> categoryTotals = {};

  Map<String,double> peer={
    "food":4000,
    "transport":1500,
    "shopping":2500,
    "rent":7000
  };

  @override
  void initState() {
    super.initState();

    FirebaseFirestore.instance
    .collection("users")
    .doc(currentUser)
    .collection("meta")
    .doc("salary")
    .get()
.then((doc) {
      aiSalary = doc.data()?['amount'] ?? 0;
    });

    FirebaseFirestore.instance
    .collection("users")
    .doc(currentUser)
    .collection("expenses")
    .snapshots()
    .listen(
(snap) {
      aiTotalExpense = 0;
      categoryTotals.clear();

      for (var d in snap.docs) {
        double amt = d['amount'] ?? 0;
        String cat = d['category'].toString().toLowerCase();

        aiTotalExpense += amt;
        categoryTotals[cat] = (categoryTotals[cat] ?? 0) + amt;
      }

      setState(() {});
    });
  }

  Widget card(String t, Widget c){
    return Container(
      margin:const EdgeInsets.only(bottom:15),
      padding:const EdgeInsets.all(15),
      decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(15)),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(t,style:const TextStyle(fontWeight:FontWeight.bold)),
        const SizedBox(height:10),
        c
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title:const Text("AI Agents")),
      body:ListView(padding:const EdgeInsets.all(16),children:[

card("🎯 Future Goal Planner", Column(children: [

  TextField(controller: goalName, decoration: input("Goal Name")),
  TextField(
      controller: goalAmount,
      decoration: input("Goal Amount ₹"),
      keyboardType: TextInputType.number),
  TextField(
      controller: goalDuration,
      decoration: input("Duration (number only)"),
      keyboardType: TextInputType.number),

  DropdownButton<String>(
    value: goalMode,
    items: ["Monthly", "Yearly"]
        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
        .toList(),
    onChanged: (v) {
      setState(() => goalMode = v!);
    },
  ),

  ElevatedButton(
    onPressed: () {

      if (goalName.text.isEmpty ||
          goalAmount.text.isEmpty ||
          goalDuration.text.isEmpty) {
        setState(() {
          f1 = "Please fill all fields";
        });
        return;
      }

      double amountGoal = double.tryParse(goalAmount.text) ?? 0;
      double duration = double.tryParse(goalDuration.text) ?? 0;

      if (duration == 0) {
        setState(() {
          f1 = "Duration must be number like 5";
        });
        return;
      }

      double months = goalMode == "Monthly" ? duration : duration * 12;

      double monthlyRequired = amountGoal / months;
      double currentSaving = aiSalary - aiTotalExpense;

      setState(() {
        f1 =
            "Goal: ${goalName.text}\n\n"
            "Monthly Needed: ₹${monthlyRequired.toInt()}\n"
            "Your Saving: ₹${currentSaving.toInt()}\n"
            "Salary: ₹${aiSalary.toInt()}\n"
            "Expense: ₹${aiTotalExpense.toInt()}";
      });
    },
    child: const Text("Plan Goal"),
  ),

  const SizedBox(height: 10),

  Text(f1),

])),


card("🛒 FEATURE 2 – Smart Purchase Justification", Column(children: [

TextField(controller: category, decoration: input("Item (shoes / food / phone etc)")),
TextField(controller: amount, decoration: input("Price ₹"), keyboardType: TextInputType.number),

ElevatedButton(onPressed:(){

double price = double.tryParse(amount.text) ?? 0;
String item = category.text.toLowerCase();

if(item.isEmpty || price==0){
setState((){ f2="⚠ Please enter item and price"; });
return;
}

// ---------------- SMART REAL WORLD CLASSIFICATION ----------------

double percentOfSalary = (price / aiSalary) * 100;

String type;

// Always necessary items
if(item.contains("rent") ||
   item.contains("medicine") ||
   item.contains("fees") ||
   item.contains("hospital") ||
   item.contains("food")) {

  type = "Necessary 🟢";
}

// Important lifestyle items
else if(item.contains("shoe") ||
        item.contains("phone") ||
        item.contains("laptop") ||
        item.contains("electronics") ||
        item.contains("clothes")) {

  if(percentOfSalary <= 25){
    type = "Important 🟡";
  } else {
    type = "Luxury 🔴";
  }
}

// Price based fallback
else if(percentOfSalary <= 5){

  type = "Necessary 🟢";

}else if(percentOfSalary <= 15){

  type = "Important 🟡";

}else{

  type = "Luxury 🔴";
}
// ---------------- CURRENT SAVINGS ----------------

double currentSaving = aiSalary - aiTotalExpense;
double newSaving = currentSaving - price;

// ---------------- IF GOAL EXISTS ----------------

if(goalAmount.text.isNotEmpty && goalDuration.text.isNotEmpty){

double goalAmt = double.tryParse(goalAmount.text) ?? 0;
double dur = double.tryParse(goalDuration.text) ?? 1;

double months = goalMode=="Monthly"? dur : dur*12;
double monthlyNeed = goalAmt / months;

if(newSaving >= monthlyNeed){

f2 =
"Category: $type\n\n"
"✅ Buying this won’t affect your goal 👍\n"
"💰 Savings after purchase: ₹${newSaving.toInt()}";

}else{

double gap = monthlyNeed - newSaving;
int delay = (gap / monthlyNeed).ceil();

f2 =
"Category: $type\n\n"
"⚠ This purchase delays your goal by ~$delay month(s)\n"
"Short by ₹${gap.toInt()}\n\n"
"💡 Suggestion: Delay or find cheaper option";
}

}else{

// ---------------- NO GOAL MODE ----------------

if(type.contains("Necessary")){
f2 =
"Category: $type\n\n"
"Health & basics first ❤️\n"
"Savings impact: ₹${price.toInt()}";
}
else if(type.contains("Important")){
f2 =
"Category: $type\n\n"
"This uses ${percentOfSalary.toInt()}% of salary\n"
"Buy if really needed 👍";
}
else{
f2 =
"Category: $type\n\n"
"❌ Avoidable luxury\n"
"Skipping saves ₹${price.toInt()} this month";
}

}

setState((){});

}, child: const Text("Check")),

const SizedBox(height:10),
Text(f2)

])),



card("📊 FEATURE 3 – Financial Health & Regret Predictor", Column(children: [

ElevatedButton(
  onPressed: () {

    double expenseRatio = aiSalary == 0 ? 0 : (aiTotalExpense / aiSalary) * 100;
    double currentSaving = aiSalary - aiTotalExpense;

    // ----- Calculate Luxury Ratio -----
    double luxuryTotal = 0;

    categoryTotals.forEach((key, value) {
      double percent = (value / aiSalary) * 100;
      if (percent > 15) {
        luxuryTotal += value;
      }
    });

    double luxuryRatio = aiTotalExpense == 0 ? 0 : (luxuryTotal / aiTotalExpense) * 100;

    // ----- Health Score -----
    int score = 100;

    if (expenseRatio > 80) score -= 30;
    else if (expenseRatio > 65) score -= 20;
    else if (expenseRatio > 50) score -= 10;

    if (luxuryRatio > 25) score -= 20;

    bool goalDelayed = false;

    if (goalAmount.text.isNotEmpty && goalDuration.text.isNotEmpty) {
      double goalAmt = double.tryParse(goalAmount.text) ?? 0;
      double dur = double.tryParse(goalDuration.text) ?? 1;

      double months = goalMode == "Monthly" ? dur : dur * 12;
      double monthlyNeed = goalAmt / months;

      if (currentSaving < monthlyNeed) {
        score -= 20;
        goalDelayed = true;
      }
    }

    if (currentSaving < (aiSalary * 0.1)) {
      score -= 10; // No emergency buffer
    }

    if (score < 0) score = 0;

    // ----- Regret Level -----
    String level;
    if (score >= 80) level = "😄 Excellent";
    else if (score >= 60) level = "🙂 Good";
    else if (score >= 40) level = "😐 Risky";
    else level = "😭 Critical";

    // ----- Personality -----
    String personality;
    if (luxuryRatio > 30) personality = "Impulsive Spender 🔥";
    else if (luxuryRatio > 15) personality = "Balanced Spender 🙂";
    else personality = "Disciplined Saver 💪";

    // ----- Advice -----
    String advice = "";

    if (expenseRatio > 80) {
      advice += "• Reduce overall spending\n";
    }
    if (luxuryRatio > 25) {
      advice += "• Cut luxury expenses\n";
    }
    if (goalDelayed) {
      advice += "• Adjust goal or increase savings\n";
    }
    if (currentSaving < (aiSalary * 0.1)) {
      advice += "• Build emergency buffer (10% rule)\n";
    }

    if (advice.isEmpty) {
      advice = "Keep going! You're financially stable 💚";
    }

    setState(() {
      f3 =
          "💯 Financial Health Score: $score / 100\n"
          "Status: $level\n\n"
          "📈 Expense Ratio: ${expenseRatio.toStringAsFixed(1)}%\n"
          "🛍 Luxury Ratio: ${luxuryRatio.toStringAsFixed(1)}%\n\n"
          "🧠 Personality: $personality\n\n"
          "📌 Advice:\n$advice";
    });

  },
  child: const Text("Analyze Month"),
),

const SizedBox(height: 10),
Text(f3)

])),


card("🧾 FEATURE 4 – AI Monthly Financial Summary (Pro)", Column(children: [

ElevatedButton(
  onPressed: () {

    if (aiSalary == 0) {
      setState(() {
        f4 = "⚠ Salary not loaded.";
      });
      return;
    }

    double expenseRatio =
        (aiTotalExpense / aiSalary) * 100;

    double saving = aiSalary - aiTotalExpense;

    // -------- Savings Quality --------
    String savingQuality;
    double savingPercent = (saving / aiSalary) * 100;

    if (savingPercent >= 20) {
      savingQuality = "Excellent Saver 💪";
    } else if (savingPercent >= 10) {
      savingQuality = "Decent Saver 🙂";
    } else {
      savingQuality = "Weak Saver ⚠";
    }

    // -------- Biggest Category --------
    String topCategory = "None";
    double topValue = 0;

    categoryTotals.forEach((key, value) {
      if (value > topValue) {
        topValue = value;
        topCategory = key;
      }
    });

    // -------- Emergency Runway --------
    double runwayMonths = aiTotalExpense == 0
        ? 0
        : saving / aiTotalExpense;

    // -------- Goal Status --------
    String goalText = "";
    bool goalDelayed = false;

    if (goalAmount.text.isNotEmpty && goalDuration.text.isNotEmpty) {

      double gAmt = double.tryParse(goalAmount.text) ?? 0;
      double dur = double.tryParse(goalDuration.text) ?? 1;

      double months = goalMode == "Monthly" ? dur : dur * 12;
      double need = gAmt / months;

      if (saving < need) {
        goalDelayed = true;
        goalText =
            "⚠ Your goal '${goalName.text}' is currently delayed.\n";
      } else {
        goalText =
            "✅ Your goal '${goalName.text}' is on track.\n";
      }
    }

    // -------- Spending Status --------
    String spendingStatus;
    if (expenseRatio < 50)
      spendingStatus = "Excellent spending control 😄";
    else if (expenseRatio < 65)
      spendingStatus = "Good financial balance 🙂";
    else if (expenseRatio < 80)
      spendingStatus = "Risky spending level 😐";
    else
      spendingStatus = "Critical overspending 😭";

    // -------- Action Plan --------
    String actionPlan = "";

    if (expenseRatio > 70) {
      actionPlan += "• Reduce overall expenses\n";
    }

    if (topCategory != "None") {
      actionPlan += "• Cut spending in '$topCategory'\n";
    }

    if (saving < aiSalary * 0.1) {
      actionPlan += "• Build emergency buffer (10% rule)\n";
    }

    if (goalDelayed) {
      actionPlan += "• Adjust spending to protect your goal\n";
    }

    if (actionPlan.isEmpty) {
      actionPlan = "You are managing money very well 💚";
    }

    setState(() {
      f4 =
          "📊 Monthly Financial Summary\n\n"
          "💰 Salary: ₹${aiSalary.toInt()}\n"
          "💸 Expense: ₹${aiTotalExpense.toInt()}\n"
          "💵 Savings: ₹${saving.toInt()}\n\n"
          "You spent ${expenseRatio.toStringAsFixed(1)}% of income.\n"
          "$spendingStatus\n\n"
          "🧠 Savings Quality: $savingQuality\n"
          "🏆 Top Category: $topCategory (₹${topValue.toInt()})\n"
          "⏳ Emergency Runway: ${runwayMonths.toStringAsFixed(1)} month(s)\n\n"
          "$goalText\n"
          "🎯 Action Plan:\n$actionPlan";
    });

  },
  child: const Text("Generate Pro Summary"),
),

const SizedBox(height: 12),
Text(f4)

])),


card("👥 FEATURE 5 – Smart Peer Benchmark", Column(children: [

ElevatedButton(onPressed:(){

if(aiSalary==0){
setState((){ f5="⚠ Salary not loaded"; });
return;
}

// -------- Peer Budget Model (% of salary) --------
Map<String,double> peerPercent = {
"food":0.18,
"transport":0.08,
"shopping":0.10,
"rent":0.30,
"others":0.12
};

// -------- Calculate Peer Values --------
Map<String,double> peerValues = {};
peerPercent.forEach((k,v){
peerValues[k] = aiSalary * v;
});

// -------- Compare With User --------
String result = "";
String advice = "";

peerValues.forEach((cat,peerAmt){

double userAmt = categoryTotals[cat] ?? 0;
double diff = userAmt - peerAmt;

if(userAmt==0) return;

if(diff > peerAmt*0.15){
result += "🔴 $cat: You spend ₹${userAmt.toInt()} (Peers ~₹${peerAmt.toInt()})\n";
advice += "• Reduce $cat\n";
}
else if(diff < -peerAmt*0.15){
result += "🟢 $cat: You save more than peers 👍\n";
}
else{
result += "🟡 $cat: Normal spending\n";
}

});

// -------- Fallback --------
if(result.isEmpty){
result = "Not enough category data yet.";
}

if(advice.isEmpty){
advice = "Great balance compared to peers 💚";
}

setState((){

f5 =
"📊 Peer Comparison (People with similar salary)\n\n"
"$result\n"
"💡 Suggestions:\n$advice";

});

}, child: const Text("Compare With Peers")),

const SizedBox(height:10),
Text(f5)


])),
const SizedBox(height: 20),

SizedBox(
  height: 200,
  child: BarChart(
    BarChartData(
      maxY: aiSalary == 0 ? 100 : aiSalary,
      barGroups: [

        BarChartGroupData(x: 0, barRods: [
          BarChartRodData(
            toY: aiSalary,
            width: 30,
          )
        ]),

        BarChartGroupData(x: 1, barRods: [
          BarChartRodData(
            toY: aiTotalExpense,
            width: 30,
          )
        ]),

      ],
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              if (value == 0) return const Text("Salary");
              if (value == 1) return const Text("Expense");
              return const Text("");
            },
          ),
        ),
      ),
    ),
  ),
),



      ]),
    );
  }
}


InputDecoration input(String h) =>
    InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      hintText: h,
    );


// scanpaypage 

class ScanPayPage extends StatefulWidget {
  const ScanPayPage({super.key});

  @override
  State<ScanPayPage> createState() => _ScanPayPageState();
}

class _ScanPayPageState extends State<ScanPayPage> {

  bool scanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan & Pay 📷")),
      body: MobileScanner(
        onDetect: (BarcodeCapture capture) async {

          if(scanned) return;
          scanned = true;

          final String code =
              capture.barcodes.first.rawValue ?? "Unknown QR";

          final pin = TextEditingController();

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => AlertDialog(
              title: const Text("Fake UPI Payment 💳"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Pay ₹500 to QR Merchant\n\n$code"),
                  const SizedBox(height:10),
                  TextField(
                    controller: pin,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    decoration: input("Enter UPI PIN"),
                  )
                ],
              ),
              actions: [
                TextButton(
                  onPressed: (){
                    Navigator.pop(context);
                    scanned = false;
                  },
                  child: const Text("Cancel"),
                ),

                ElevatedButton(
                  onPressed: () async {

                    Navigator.pop(context);

                    await FirebaseFirestore.instance
                        .collection("users")
                        .doc(currentUser)
                        .collection("expenses")
                        .add({
                      "amount": 500,
                      "category": "QR Payment",
                      "date": Timestamp.now()
                    });

                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Payment Successful 🎉"),
                        content: const Text("₹500 Paid Successfully"),
                        actions: [
                          TextButton(
                            onPressed: (){
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            child: const Text("OK"),
                          )
                        ],
                      ),
                    );
                  },
                  child: const Text("Pay"),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

// ================= HISTORY PAGE =================

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {

    if(currentUser.isEmpty){
      return const Scaffold(
        body: Center(child: Text("Please login again")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Expense History 📜")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("users")
            .doc(currentUser)
            .collection("expenses")
            .orderBy("date", descending: true)
            .snapshots(),

        builder: (_, snap) {

          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snap.data!.docs.isEmpty) {
            return const Center(child: Text("No expenses yet"));
          }

          return ListView(
            children: snap.data!.docs.map((e) {

              DateTime dt =
                  e['date'] is Timestamp ? e['date'].toDate() : DateTime.now();

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.payments)),
                  title: Text(
                    e['category'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("${dt.day}/${dt.month}/${dt.year}"),
                  trailing: Text(
                    "₹${e['amount']}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
