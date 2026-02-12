
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Drawers.dart';
import 'data.dart';

class filter  extends StatefulWidget {
  const filter ({super.key});

  @override
  State<filter> createState() => _filter();

}

class _filter extends State<filter> {
  List inputData = chipData;
  List Offer = OfferData;
  List Discount =DiscountData;
  bool isTopBottomSelected = true;
  bool isSelected =false;

  _filter(){
    _selectedVal = _productList[0];

  }
  final _productList =["Sports Wear","medium","large","Xlarge"];
  String? _selectedVal = "";

  @override

  double lvalue =0.0;
  double uvalue = 100.0;
  RangeValues values = RangeValues(0.0, 100.0);
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body:
        SingleChildScrollView(
          child: Column(
            children: [
              Center(child: Padding(
                padding: const EdgeInsets.only(top:10.0),
                child: Text("Filter",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 24),),
              )
              ),
              Text("Lorem ipsum is simply dummy text of the printing",style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500),),
              Text("and typesetting industry",style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500),),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0,left: 16),
                    child: Text("Prising",style: TextStyle(color: Colors.purple,fontWeight: FontWeight.w500),),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left:16.0),
                        child: Text("Min Price",style: TextStyle(color: Colors.grey.shade600),),
                      ),
                    ],
                  ),
                  Row(children: [Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Text("Max Price",style: TextStyle(color: Colors.grey.shade600),),
                  )],)
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: RangeSlider(
                    activeColor: Colors.purple,
                    divisions: 10,
                    min: lvalue,
                    max:uvalue ,
                    values: values,
                    onChanged:(value){
                      setState(() {
                        values = value;
                      });
                    }),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:70.0),
                    child: Container(
                      height: 25,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4)
                      ),

                      child: Center(child: Text("1000",style: TextStyle(color: Colors.grey.shade600),)),

                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 70.0),
                    child: Container(
                      height: 25,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4)
                      ),

                      child: Center(child: Text("12,000",style: TextStyle(color: Colors.grey.shade600),)),
                    ),
                  )
                ],
              ),
              Divider(
                color: Colors.grey,
                height: 24,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:16.0),
                    child: Text("Sort By",style: TextStyle(color: Colors.purple,fontSize: 14,fontWeight: FontWeight.w500),),
                  )
                ],
              ) ,
              Padding(
                padding: const EdgeInsets.only(left:16.0,right: 16),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: ElevatedButton(
                          onPressed: (){
                            setState(() {
                              isTopBottomSelected =true;
                            });
                          },style: ElevatedButton.styleFrom(
                        // backgroundColor: SortBy =="Top-Bottom" ? Colors.purple : Colors.grey,
                        backgroundColor: isTopBottomSelected ? Colors.purple :Colors.white,
                        side:isTopBottomSelected ? BorderSide.none : BorderSide(color: Colors.purple),

                      ), child:Text("Top-Bottom",style: TextStyle(color:isTopBottomSelected ?Colors.white:Colors.black),) )),
                      SizedBox(
                        width: 16,
                      ),
                      ElevatedButton(
                          onPressed: (){
                            setState(() {
                              isTopBottomSelected =false;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal:50,vertical:2),
                            // backgroundColor: SortBy =="Top-Bottom" ? Colors.purple : Colors.grey,
                            side:isTopBottomSelected ?BorderSide(color: Colors.purple) :BorderSide.none  ,
                            backgroundColor: isTopBottomSelected ? Colors.white :Colors.purple,
                          ),
                          child:Text("Bottom-top",style: TextStyle(color:isTopBottomSelected ?Colors.black:Colors.white),
                          ) ),
                    ],
                  ),
                ),
              ),
              Divider(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16.0,right: 16,top: 6),
                child: SizedBox(
                  height: 50,
                  child: DropdownButtonFormField(
                      icon: Icon(Icons.arrow_drop_down),
                      decoration:InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30)
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient:LinearGradient(colors: [Colors.purple,Colors.pink]) ,
                              ),
                              child: Icon(Icons.list,size: 16,)),
                        ),
                      ),
                      value: _selectedVal,style: TextStyle(color: Colors.grey.shade600,fontSize: 14),
                      items: _productList.map((e)=>DropdownMenuItem(child: Text(e),value: e,)).toList(),
                      onChanged: (val){
                        _selectedVal =_selectedVal as String;
                      }),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,top: 4),
                child: Row(
                  children: [
                    Text("Brand",style: TextStyle(color:Colors.purple,fontWeight: FontWeight.w500),),
                  ],
                ),
              ),

              // InputChip(label:Text("filter",style: TextStyle(color: isSelected ? Colors.white : Colors.black),),
              //   selectedColor: Colors.white,
              //   side: isSelected ? BorderSide.none : BorderSide(color: Colors.purple),
              //   backgroundColor: isSelected ? Colors.purple : Colors.white,
              //  deleteIcon: isSelected ?Icon(Icons.check):Icon(Icons.cancel),
              //   onPressed: (){
              //   setState(() {
              //     isSelected =!isSelected;
              //   });
              //   },
              //   onDeleted: (){},
              //
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Wrap(
                          spacing: 8,
                          children: inputData.map<Widget>((data) {
                            return InputChip(

                                deleteIcon: Icon(Icons.cancel,color: data['selected']? Colors.white :Colors.purple,),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                side: BorderSide(color: Colors.purple,width: 2),
                                label: Text(data['name'],style: TextStyle(color: data['selected'] ? Colors.white : Colors.black,),),
                                labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                                labelPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 6),
                                checkmarkColor: data['selected'] ?Colors.white :Colors.purple,
                                selected: data['selected'],
                                selectedColor: Colors.purple ,
                                onSelected: (bool selected) {
                              setState(() {
                                data['selected'] = selected;
                              });
                            },
                            onDeleted: (){
                            setState(() {
                            inputData.remove(data);
                            });
                            },
                            );
                          }).toList(), // Ensure it returns a List<Widget>
                        ),
                      ),

                    ],
                  ),

                ],
              ),
              Divider(
                height: 16,
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,top: 4),
                child: Row(
                  children: [
                    Text("Offers",style: TextStyle(color:Colors.purple,fontWeight: FontWeight.w500),),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Wrap(
                          spacing: 8,
                          children: Offer.map<Widget>((data) {
                            return InputChip(

                              deleteIcon: Icon(Icons.cancel,color: data['selected']? Colors.white :Colors.purple,),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                              side: BorderSide(color: Colors.purple,width: 2),
                              label: Text(data['name'],style: TextStyle(color: data['selected'] ? Colors.white : Colors.black,),),
                              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                              labelPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 1),
                              checkmarkColor: data['selected'] ?Colors.white :Colors.purple,
                              selected: data['selected'],
                              selectedColor: Colors.purple,
                              onSelected: (bool selected) {
                                setState(() {
                                  data['selected'] = selected;
                                });
                              },
                              onDeleted: (){
                                setState(() {
                                  Offer.remove(data);
                                });
                              },
                            );
                          }).toList(), // Ensure it returns a List<Widget>
                        ),
                      ),

                    ],
                  ),

                ],
              ),
              Divider(
                height: 16,
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,top: 4),
                child: Row(
                  children: [
                    Text("Offers",style: TextStyle(color:Colors.purple,fontWeight: FontWeight.w500),),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Wrap(
                          spacing: 8,
                          children: Discount.map<Widget>((data) {
                            return InputChip(

                              deleteIcon: Icon(Icons.cancel,color: data['selected']? Colors.white :Colors.purple,),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                              side: BorderSide(color: Colors.purple,width: 2),
                              label: Text(data['name'],style: TextStyle(color: data['selected'] ? Colors.white : Colors.black,),),
                              labelStyle:  TextStyle(fontWeight: FontWeight.bold),
                              labelPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 1),
                              selected: data['selected'],
                              checkmarkColor: data['selected'] ?Colors.white :Colors.purple,
                              selectedColor: Colors.purple,
                              onSelected: (bool selected) {
                                setState(() {
                                  data['selected'] = selected;
                                });
                              },
                              onDeleted: (){
                                setState(() {

                                  Discount.remove(data);
                                });
                              },
                            );
                          }).toList(), // Ensure it returns a List<Widget>
                        ),
                      ),

                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Stack(
                        children: [
                          Positioned.fill(child:Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors:[Colors.purple,Colors.pink]),
                            ),
                          )),
                          Center(
                            child: TextButton(
                                style: TextButton.styleFrom(

                                ),
                                onPressed: (){ Navigator.push(context, MaterialPageRoute(builder: (context) => Drawers(),));
                                }, child: Text("Sumbit",style: TextStyle(color: Colors.white),)),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
