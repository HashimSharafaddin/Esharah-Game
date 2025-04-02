

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sign_lang_game/config/app_dimensions.dart';
import 'package:sign_lang_game/core/presentation/shapes.dart';

class LayersBackgroundWidget extends StatelessWidget {
  const LayersBackgroundWidget({super.key});

  
  
  @override
  Widget build(BuildContext context) {
    return 
        Container(
          height: AppDimensions.getHeight(context, 100),
          width: AppDimensions.getWidth(context, 100),
          child: Stack(
            children: [

              Positioned(
                left: MediaQuery.of(context).size.width /2 ,  
                bottom: MediaQuery.of(context).size.height,   
                child: CustomPaint(
                  size: Size(400, 200),  
                  painter: TopHalfCirclePainter(),
                ),
              ),




              Positioned(
                right: 110,  
                bottom: 0,   
                // bottom: 0,
                child: CustomPaint(
                  size: Size(400, 200),  
                  painter: BottomHalfCirclePainter(),
                ),
              ),


              Positioned(
                right: 0,
                bottom: 0,
                child: CustomPaint(
                  size: Size(100, 100),
                  painter: ColoredCirclePainter(circleColor: Colors.deepPurple.withOpacity(0.8)),
                ),
              ),


              Positioned(
                left: AppDimensions.getWidth(context, 5),
                top: AppDimensions.getHeight(context, 30),
                child: CustomPaint(
                  size: Size(100, 100),
                  painter: ColoredCirclePainter(circleColor: Colors.redAccent.withOpacity(0.3)),
                ),
              ),


              Positioned(
                right: 0,
                top: AppDimensions.getHeight(context, 50),
                child: CustomPaint(
                  size: Size(100, 100),
                  painter: ColoredCirclePainter(circleColor: Colors.green.withOpacity(0.3), circleSize: 70),
                ),
              ),


            ],
          ),
        );
  }
  
  
  
}