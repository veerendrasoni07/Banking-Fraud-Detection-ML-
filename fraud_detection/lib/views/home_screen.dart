import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:fraud_detection/controller/tensor_flow_logic.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _oldbalanceOrgController = TextEditingController();
  final TextEditingController _newbalanceOrigController = TextEditingController();
  final TextEditingController _oldbalanceDestController = TextEditingController();
  final TextEditingController _newbalanceDestController = TextEditingController();
  final TensorFlowLogic _tensorFlowLogic = TensorFlowLogic();
  String? type;
  List<String> typeList = ['PAYMENT','TRANSFER','CASH_OUT','CASH_IN','DEBIT'];

  int? prediction;

  void _predictFraud()async{
    try{
      final model_prediction = await _tensorFlowLogic.predictFraud({
        'type':type,
        'amount':double.parse(_amountController.text),
        'oldbalanceOrg':double.parse(_oldbalanceOrgController.text),
        'newbalanceOrig':double.parse(_newbalanceOrigController.text),
        'oldbalanceDest':double.parse(_oldbalanceDestController.text),
        'newbalanceDest':double.parse(_newbalanceDestController.text),
      });
      print(model_prediction);
      setState(() {
        prediction = model_prediction;
      });
    }catch(e) {
      print("Error Occurred : $e");
    }
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade200,
      appBar: AppBar(
        title: Text(
            "Fraud Detection",
          style: GoogleFonts.sansita(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.7
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // type , amount , oldbalanceOrg (sender), newbalanceOrig(sender),oldbalanceDest(receiver),newbalanceDest(receiver)
                CustomDropdown(
                    items: typeList,
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Please Select Transaction Type";
                      }
                      return null;
                    },
                    onChanged: (value){
                      setState(() {
                        type = value!;
                      });
                    }
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      hintText: "Amount",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0)
                      ),
                      filled: true,
                      label: Text("Amount",style: TextStyle(fontWeight: FontWeight.bold,letterSpacing: 2,color: Colors.black,fontSize: 18),),
                      fillColor: Colors.white70,
                      contentPadding: EdgeInsets.all(10.0),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () {
                          _amountController.clear();
                        },
                      )
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return "Please Enter Amount";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _oldbalanceOrgController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Old Balance (Sender)",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0)
                      ),
                    filled: true,
                    label: Text("Old Balance (Sender)",style: TextStyle(fontWeight: FontWeight.bold,letterSpacing: 2,color: Colors.black,fontSize: 18),),
                    fillColor: Colors.white70,
                    contentPadding: EdgeInsets.all(10.0),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _oldbalanceOrgController.clear();
                      },
                    )
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Please Enter Old Balance";
                    }
                    return null;
                  }
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _newbalanceOrigController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "New Balance (Sender)",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0)
                      ),
                    filled: true,
                    fillColor: Colors.white70,
                      label:  Text("New Balance (Sender)",style: TextStyle(fontWeight: FontWeight.bold,letterSpacing: 2,color: Colors.black,fontSize: 18),),
                    contentPadding: EdgeInsets.all(10.0),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _newbalanceOrigController.clear();
                      },
                    )
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty ){
                      return 'Please Enter New Balance';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _oldbalanceDestController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Old Balance (Receiver)",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15.0)
                      ),
                    filled: true,
                    label: Text("Old Balance (Receiver)",style: TextStyle(fontWeight: FontWeight.bold,letterSpacing: 2,color: Colors.black,fontSize: 18),),
                    fillColor: Colors.white70,
                    contentPadding: EdgeInsets.all(10.0),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _oldbalanceDestController.clear();
                      },
                    )
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Please Enter Old Balance";
                    }
                    return null;
                  }
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _newbalanceDestController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "New Balance (Receiver)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0)
                    ),
                    filled: true,
                    fillColor: Colors.white70,
                      label: Text("New Balance (Receiver)",style: TextStyle(fontWeight: FontWeight.bold,letterSpacing: 2,color: Colors.black,fontSize: 18),),
                    contentPadding: EdgeInsets.all(10.0),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _newbalanceDestController.clear();
                      },
                    )
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter New Balance';
                    }
                    return null;
                  }
                ),

                SizedBox(height: 40,),
                ElevatedButton(
                    onPressed: ()async{
                      if(_formKey.currentState!.validate()){
                        _predictFraud();
                        showDialog(
                            context: context,
                            builder: (context){
                              return AlertDialog(
                                backgroundColor: prediction==0 ? Colors.green : Colors.red,
                                title: Text(
                                  "Prediction Result :",
                                  style: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 40,
                                      color: Colors.black
                                  ),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Center(
                                      child: Text(
                                          prediction == 0 ? "The Transaction is not fraud!" : "Transaction can be fraud!",
                                          style: GoogleFonts.montserrat(
                                              fontSize: 30,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold
                                          )
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                        );
                      }
                    },
                    child: Text(
                      "Predict",
                      style: GoogleFonts.sansita(
                      fontSize: 30,
                      fontWeight: FontWeight.bold
                    ),)
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
