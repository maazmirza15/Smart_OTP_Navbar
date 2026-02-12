import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Drawer(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),

        child:Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top:14.0),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 30,
                  backgroundImage:NetworkImage("https://tse2.mm.bing.net/th?id=OIP.Z306v3XdxhOaxBFGfHku7wHaHw&pid=Api&P=0&h=180"),
                ),
                title:Row(
                  children: [
                    Text("Vishal",style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(
                      width: 6,
                    ),
                    Icon(Icons.error,color: Colors.red)
                  ],
                ),
                subtitle: Text("16340",style: TextStyle(color: Colors.grey.shade400,fontWeight: FontWeight.bold),),
                trailing: InkWell(
                    onTap: () => {
                      Navigator.pop(context)
                    },
                    child: Icon(Icons.close)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left:8.0,right: 8),
              child: Divider(
                height: 20,
                thickness: 2,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(
                      color: Colors.grey.shade300
                  ),
                  boxShadow:[
                    BoxShadow(
                      color:Colors.grey.withOpacity(0.5) ,
                      blurRadius: 7,
                      offset: Offset(0, 0),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Text("see your weekly performance",style: TextStyle(color: Colors.blue.shade600,fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Icon(Icons.arrow_forward_ios,size: 16,color: Colors.grey,),
                    )
                  ],
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.history,),
              title: Text("Trip History",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),

            ),
            ListTile(
              leading: Icon(Icons.currency_rupee),
              title: Text("Weekly Payout",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.fingerprint),
              title: Text("Attendence",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.event_note),
              title: Text("Cash Submission",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.charging_station),
              title: Text("Charges",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.forward_to_inbox),
              title: Text("Inbox",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.tv),
              title: Text("PathShala",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing:Container(
                width: 60,
                height: 25,
                child: Center(child: Text("Updated",style: TextStyle(color: Colors.white),)),
                decoration: BoxDecoration(
                  color:Colors.green ,
                  borderRadius: BorderRadius.circular(4),
                ),

              ) ,
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.error_outline),
              title: Text("Issues",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.group),
              title: Text("Refer & Earn",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.qr_code),
              title: Text("Profile QR",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.shield),
              title: Text("Safety Guidlines",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.location_on),
              title: Text("Pickup Distance",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout",style: TextStyle(fontWeight: FontWeight.bold),),
              visualDensity: VisualDensity(vertical: -3),
            ),
            SizedBox(
              height: 8,
            ),
            Text("version-4.9.1",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.w500),)
          ],
        ),

      ),
    );
  }
}
