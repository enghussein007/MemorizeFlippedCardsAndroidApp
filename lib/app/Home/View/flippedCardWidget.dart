import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

import '../../shared/components/constants/colors.dart';

class FlippedCardWidget extends StatelessWidget {
  const FlippedCardWidget({super.key, required this.note});
  final Map note;



  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 20.0,
      margin: const EdgeInsets.all(16),
      //color:  Colors.orange,
      child: FlipCard(
        direction: FlipDirection.HORIZONTAL,
        side: CardSide.FRONT,
        speed: 200,
        onFlipDone: (status) {
         // print(status);
        },
        front: Container(
          decoration:  BoxDecoration(
            color:colors[note['colorIndex']],
              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
          ),
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text("${note['title']}",style: const TextStyle(fontSize: 28,fontWeight: FontWeight.bold,color: Colors.white),),
                const SizedBox(height: 20,),
                Text("${note['date']}",textAlign: TextAlign.center,style: const TextStyle(fontWeight: FontWeight.bold,)),

              ],
            ),
          ),
        ),
        back: Container(
          decoration: const BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text("${note['content']}",style: const TextStyle(fontSize: 28,fontWeight: FontWeight.bold,color: Colors.white),),
                const SizedBox(height: 20,),
                Text("${note['date']}",textAlign: TextAlign.center,style: const TextStyle(fontWeight: FontWeight.bold,))

              ],
            ),
          ),
        ),
      ),
    );
  }
}
