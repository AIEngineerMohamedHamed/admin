import 'package:admin_asser_side/core/utilis/constants/colors.dart';
import 'package:flutter/material.dart';

import '../widgets/request_container.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: ColorManger.whiteColor,
      appBar: AppBar(backgroundColor: ColorManger.whiteColor,
      automaticallyImplyLeading: false,
      elevation: 0,
      title: Text("Orders Requests",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w600),),),



      body:  Padding(
        padding: const EdgeInsets. symmetric(vertical: 30,horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
          
          
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Running Orders",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorManger.primaryColor,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: ColorManger.greyMutedSecondaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              requestContainer(),
              SizedBox(height: 10,),  requestContainer(),
              SizedBox(height: 10,),  requestContainer(),
              SizedBox(height: 10,),  requestContainer(),
              SizedBox(height: 10,),
          
          
          ],),
        ),
      ),);
  }

  }