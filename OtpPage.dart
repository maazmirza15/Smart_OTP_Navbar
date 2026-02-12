// import 'package:chatapp/Drawers.dart';
import 'filter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

// import 'filter.dart';

class OtpPage extends StatefulWidget {
  const OtpPage ({super.key});
   // TODO: implement

  @override
  State<OtpPage> createState() => _OtpPage();
}

class _OtpPage extends State<OtpPage> {
  final TextEditingController OtpNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final defaultPintheme =PinTheme(
      width: 50,
      height: 56,
      textStyle:TextStyle(
        fontSize: 22,
        color: Colors.black
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey.shade400,width: 2),
      ),
    );
    return SafeArea(
      child: Scaffold(
        body: Column(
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
                        child: InkWell(
                          onTap: (){

                            },
                            child: Icon(Icons.arrow_back,color: Colors.white,size: 16,))),
                  ),
                  Positioned(top: 46,
                      left: 20,
                      child: Text("BlueSmart",style: TextStyle(color: Colors.white,fontSize: 24 ,fontFamily:"FontMain",fontWeight: FontWeight.w400),)),
                  Positioned(bottom: 64,
                      left: 20,
                      child: Text("Driver App!",style:TextStyle(color: Colors.white,fontWeight: FontWeight.w600) ,))
                ]
            ),
            SizedBox(
              height: 6,
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text("Code Verification",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                ),

              ],
            ),
            SizedBox(
              height: 14,
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text("We have send a code to your phone number",style: TextStyle(fontSize: 14,color: Colors.grey,fontWeight:FontWeight.bold),),
                ),
              ],
            ),
            SizedBox(
              height: 6,
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text("Enter it here to verify your identity",style: TextStyle(fontSize: 14,color: Colors.grey,fontWeight: FontWeight.bold),),
                ),
              ],
            ),
            SizedBox(
              height: 24,
            ),

            Column(
              children: [
                Pinput(
                  controller:OtpNumberController ,
                  length: 4,
                  defaultPinTheme: defaultPintheme,
                ),
                Padding(
                  padding: const EdgeInsets.only(left:95.0,top: 24),
                  child: Row(
                    children: [
                      Text("Did'nt recieve the OTP?",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey),),
                      SizedBox(
                        width: 10,
                      ),
                      Text("Resend",style:TextStyle(fontWeight: FontWeight.bold,color: Color(0xff2c66e3)),)
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left:14.0,right: 14,top: 36),
                  child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ValueListenableBuilder(
                        valueListenable: OtpNumberController,
                        builder: (context,TextEditingValue value,_){
                          final isValid =value.text.length>=4;
                          return ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor:WidgetStatePropertyAll(
                                isValid ? MyColor.blue : MyColor.lightgrey.withOpacity(0.5),),
                              shape :WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius:BorderRadius.circular(6))) ,
                            ),
                            onPressed : isValid ? (){Navigator.push(context, MaterialPageRoute(builder: (context) => filter(),));
                            }:null ,child:Text("Verify",style: TextStyle(color: Colors.white),),
                          );
                        },
                      )),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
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
class MyColor {
  static const blue =Color(0xff2c66e3);
  static const lightgrey =Color(0xffE0E0E0);
}