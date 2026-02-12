import 'OtpPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:my_first/OtpPage.dart';


class Smart  extends StatefulWidget {
  const Smart ({super.key});

  @override
  State<Smart> createState() => _Smart();
}

class _Smart extends State<Smart> {
  final TextEditingController MobileNumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xff0045FF),
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                    children:[
                      ClipPath(
                          clipper: CustomClipPath(),
                          child: Image.asset("assets/images/BlueSmart.png")),
                      Positioned(
                        top: 16,
                        left: 16,
                        child: Container( height: 24,
                            width: 24,

                            decoration: BoxDecoration(
                                color: Colors.grey,
                                border: Border.all(

                                ),
                                borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(8),
                                    topLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                    bottomLeft: Radius.circular(8)
                                )
                            ),
                            child: Icon(Icons.arrow_back,color: Colors.white,size: 16,)),
                      ),

                      Positioned(top: 46,
                          left: 20,
                          child: Text("BlueSmart",style: TextStyle(color: Colors.white,fontSize: 24 ,fontFamily:"FontMain",fontWeight: FontWeight.w400),)),
                      Positioned(bottom: 64,
                          left: 20,
                          child: Text("Driver App!",style:TextStyle(color: Colors.white,fontWeight: FontWeight.w600) ,)),

                    ]
                ),

                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text("verify your identity",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w400),),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text("Enter Your mobileNo to continue",style: TextStyle(fontSize: 14,color: Colors.grey),),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text("Mobile Number",style: TextStyle(fontSize: 16,color: Colors.black.withOpacity(0.7) ,fontWeight: FontWeight.w500),),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: IntlPhoneField(
                    controller: MobileNumberController,

                    decoration: InputDecoration(
                        labelText: "Phone Number",
                        border: OutlineInputBorder(
                            borderSide:BorderSide()
                        )
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14.0,right: 14,top: 12),
                  child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ValueListenableBuilder(
                        valueListenable: MobileNumberController,
                        builder: (context,TextEditingValue value,_){
                          final isValid =value.text.length>=10;
                          return ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor:WidgetStatePropertyAll(
                                isValid ? MyColor.blue : MyColor.lightgrey.withOpacity(0.5),),
                              shape :WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius:BorderRadius.circular(6))) ,
                            ),
                            onPressed : isValid ? (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => OtpPage(),));
                            }:null ,child:Text("Continue",style: TextStyle(color: Colors.white),),
                          );
                        },
                      )),
                ),
                SizedBox(
                  height: 14,
                ),
                InkWell(
                    onTap: () {
                    },
                    child: Text("Want to become a Driver Partner?",style: TextStyle(color:Color(0xff0045FF),fontSize: 16,decoration:TextDecoration.underline ),))
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MyColor {
  static const blue =Color(0xff2c66e3);
  static const lightgrey =Color(0xffE0E0E0);
}

class CustomClipPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // TODO: implement getClip
    Path path =Path();
    path.lineTo(0, size.height);
    final firstCurve =Offset(0, size.height-20);
    final lastCurve =Offset(20, size.height-20);
    path.quadraticBezierTo(firstCurve.dx,firstCurve.dy, lastCurve.dx, lastCurve.dy);
    final secondfirstCurve = Offset(0, size.height-20);
    final secondLastCurve = Offset(size.width-30, size.height-20);
    path.quadraticBezierTo(secondfirstCurve.dx, secondfirstCurve.dy, secondLastCurve.dx, secondLastCurve.dy);

    final thirdFisrtCurve =Offset(size.width, size.height-20);
    final thirdLastCurve =Offset(size.width, size.height);
    path.quadraticBezierTo(thirdFisrtCurve.dx, thirdFisrtCurve.dy, thirdLastCurve.dx, thirdLastCurve.dy);
    path.lineTo(size.width, 0);
    path.close();
    return path;
    throw UnimplementedError();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    // TODO: implement shouldReclip
    return false;
    throw UnimplementedError();
  }
}
