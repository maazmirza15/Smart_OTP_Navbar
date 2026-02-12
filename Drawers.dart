import 'package:my_first/mobile_scanner_overlay.dart';

import 'Navbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'filter.dart';


class Drawers extends StatefulWidget {
  const Drawers({super.key});

  @override
  State<Drawers> createState() => _DrawersState();
}

class _DrawersState extends State<Drawers> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Navbar(),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Padding(
          padding: const EdgeInsets.only(left:56.0),
          child: Text("Check In/Out",style: TextStyle(color: Colors.white),),
        ),
        backgroundColor:Color(0xff155DFC),
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [Center(child: Padding(
            padding: const EdgeInsets.only (top:8.0),
            child: Text("Partner ID:16340",style: TextStyle(color:Color(0xff155DFC),fontSize: 16,fontWeight: FontWeight.w500),),
          )),
            Divider(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor:Color(0xff155DFC),),
                          onPressed: (){
                            showDialog(context: context, builder: (context) => CustomDialogBox(),);
                          }, child: Text("Check In",style: TextStyle(color: Colors.white),)),
                    )
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 7,

                      )
                    ]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left:8.0,top:8),
                      child: Text("You have Checked In.",style: TextStyle(color: Color(0xff5EA500),fontSize: 20,fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Text("Date",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Text("03 May 2024, 06:55 AM",style: TextStyle(color: Colors.grey.shade600),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0,top: 6),
                      child: Text("HUB",style: TextStyle(fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0,bottom:8,),
                      child: Text("samalka Hub",style: TextStyle(color: Colors.grey.shade600)),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(

                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 7,

                      )
                    ]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left:8.0,top:8),
                      child: Text("You have Checked Out.",style: TextStyle(color: Color(0xffE7000B),fontSize: 20,fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Text("Date",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Text("03 May 2024, 06:55 AM",style: TextStyle(color: Colors.grey.shade600),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0,top: 6),
                      child: Text("HUB",style: TextStyle(fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0,bottom:8,),
                      child: Text("samalka Hub",style: TextStyle(color: Colors.grey.shade600)),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16.0,left: 16,right: 16),
              child: Stack(
                  children:[
                    Container(
                      height: 200,
                      width: 400,
                      child: Card(
                        elevation: 4,

                        color: Color(0xffF0F9FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),

                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top:16.0,left: 16),
                              child: Text("New Module has been ",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top:2.0,left: 16),
                              child: Text("added.Please Complete",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top:2.0,left: 16),
                              child: Text("the training and the the earn ",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 2.0,left: 16),
                              child: Text("certificate",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),
                            ),
                            // Divider(
                            //   height: 24,
                            // ),
                            Padding(
                              padding: const EdgeInsets.only(top:32),
                              child: Container(
                                height: 46,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(bottomRight:Radius.circular(24),bottomLeft:Radius.circular(24))
                                ),

                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left:20.0),
                                      child: Text("click to Watch Videos",style: TextStyle(color: Colors.blue),),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(right: 20.0),
                                      child: Container(
                                          height: 24,
                                          width: 24,
                                          decoration: BoxDecoration(
                                              color: Colors.grey.shade300,
                                              borderRadius: BorderRadius.circular(4)
                                          ),
                                          child: Icon(Icons.arrow_forward_ios_outlined,size: 12,color: Colors.blue,)),
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(child: Image.asset("assets/images/telephone-noto-512.png",height: 100,),
                      right: 36,
                      top: -10,)
                  ]
              ),
            )
          ],
        ),
      ) ,
    );
  }
}

class CustomDialogBox extends StatefulWidget {
  const CustomDialogBox({super.key});

  @override
  State<CustomDialogBox> createState() => _CustomDialogBox();
}

class _CustomDialogBox extends State<CustomDialogBox> {
  bool isButton =true;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Color(0xffFAFAFA),
      child: Padding(
        padding: const EdgeInsets.only(top:8.0),
        child: Container(
          height: 400,
          child: Column(

            children: [
              Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:[ Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(onPressed: () { Navigator.pop(context); },style:ElevatedButton.styleFrom( shape: CircleBorder(),backgroundColor: Color(0xffFAFAFA)),
                        child: Icon(Icons.close,)),
                  )]),
              Image.asset("assets/images/watch.jpg",height: 160,),
              Padding(
                padding: const EdgeInsets.only(top:8.0),
                child: Text("Check in",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),),
              ),
              Text("Are you want to sure",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: Colors.grey),),
              Text("Checkin ?",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500,color: Colors.grey),),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 26.0),
                    child: ElevatedButton(onPressed: (){
                      setState(() {
                        isButton =true;
                        Navigator.pop(context);
                      });},style: ElevatedButton.styleFrom(
                      backgroundColor: isButton ? Colors.blue :Colors.white,
                      side:isButton ? BorderSide.none : BorderSide(color: Colors.blue),

                      minimumSize: Size(120, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ), child:Text("No",style: TextStyle(color: isButton ? Colors.white : Colors.blue),)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 26.0),
                    child: ElevatedButton(onPressed: (){

                      setState(() {
                        isButton =false;
                        Navigator.push(context, MaterialPageRoute(builder: (context) =>QRScannerScreen(),));
                      });
                    },style: ElevatedButton.styleFrom(
                      side:isButton ?BorderSide(color: Colors.blue) :BorderSide.none  ,
                      backgroundColor: isButton ? Colors.white :Colors.blue,
                      minimumSize: Size(120, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ), child:Text("Yes",style: TextStyle(color: isButton ? Colors.blue : Colors.white))),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}





