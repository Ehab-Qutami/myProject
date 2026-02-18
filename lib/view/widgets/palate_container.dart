// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
//
// class PalateContainer extends StatefulWidget {
//   final String palate;
//   const PalateContainer({Key? key, required this.palate}) : super(key: key);
//
//   @override
//   State<PalateContainer> createState() => _PalateContainerState();
// }
//
// class _PalateContainerState extends State<PalateContainer> {
//   TextEditingController lettersController = TextEditingController();
//
//   TextEditingController numbersController = TextEditingController();
//
//   FocusNode numbersFocus = FocusNode();
//
//   dividePalate(){
//   for (var element in widget.palate.characters) {
//     if(element.isNum){
//       numbersController.text = "${numbersController.text}$element";
//     }else{
//       lettersController.text = "${lettersController.text}$element ";
//     }
//   }
//   }
//
//   var maskFormatter = MaskTextInputFormatter(
//     mask: '# # #',
//     filter: {"#": RegExp(r'')},
//   );
//
//   @override
//   void initState() {
//     dividePalate();
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     numbersController.clear();
//     lettersController.clear();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: (){
//         dividePalate();
//       },
//       child: Container(
//         height: 85,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(width: .5),
//           color: Colors.white,
//         ),
//         child: Row(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 30),
//               child: Column(
//                 children: [
//                   Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8),
//                         child: Image.asset(
//                           'assets/ksa_img.png',
//                         ),
//                       )),
//                   Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 8),
//                         child: Image.asset(
//                           'assets/KSA.png',
//                         ),
//                       )),
//                 ],
//               ),
//             ),
//             Container(
//               color: Colors.black,
//               width: 1,
//             ),
//             SizedBox(
//               width: 80,
//               child: Column(
//                 children: [
//                   Center(
//                       child: Text(
//                         "letters".tr,
//                         style: const TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black),
//                       )),
//                   Padding(
//                     padding:
//                     const EdgeInsets.symmetric(vertical: 4),
//                     child: Container(
//                       height: 1,
//                       color: Colors.black,
//                     ),
//                   ),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 8.0),
//                     child: TextFormField(
//                       textAlign: TextAlign.center,
//                       controller: lettersController,
//                       readOnly: true,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                           color: Colors.black
//                       ),
//                       inputFormatters: [
//                         LengthLimitingTextInputFormatter(5),
//                         maskFormatter
//                       ],
//                       decoration: const InputDecoration(
//                         // label: Text('حروف'),
//                         // hintText: 'أ ب ج',
//                         contentPadding: EdgeInsets.symmetric(
//                             vertical: 0, horizontal: 0),
//                           border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
//                           enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
//                           focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               color: Colors.black,
//               width: 1,
//             ),
//             SizedBox(
//               width: 80,
//               child: Column(
//                 children: [
//                   Center(
//                       child: Text(
//                         'numbers'.tr,
//                         style: const TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black),
//                       )),
//                   Padding(
//                     padding:
//                     const EdgeInsets.symmetric(vertical: 4),
//                     child: Container(
//                       height: 1,
//                       color: Colors.black,
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 8.0),
//                     child: TextFormField(
//                       textAlign: TextAlign.center,
//                       controller: numbersController,
//                       keyboardType: TextInputType.text,
//                       readOnly: true,
//                       focusNode: numbersFocus,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                           color: Colors.black
//                       ),
//                       inputFormatters: [
//                         // FilteringTextInputFormatter.digitsOnly,
//                         LengthLimitingTextInputFormatter(7),
//                       ],
//                       decoration: const InputDecoration(
//                         // label: Text('أرقام'),
//                           contentPadding: EdgeInsets.symmetric(
//                               vertical: 0, horizontal: 8),
//                         border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
//                         enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
//                         focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
//                       ),
//                     ),
//                   ),
//
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   String convertLetters(letter) {
//     String result = "";
//     if (letter == "ا" || letter == "أ") {
//       result = "A";
//     } else if (letter == "ب") {
//       result = "B";
//     } else if (letter == "ح") {
//       result = "J";
//     } else if (letter == "د") {
//       result = "D";
//     } else if (letter == "ر") {
//       result = "R";
//     } else if (letter == "س") {
//       result = "S";
//     } else if (letter == "ص") {
//       result = "X";
//     } else if (letter == "ط") {
//       result = "T";
//     } else if (letter == "ع") {
//       result = "E";
//     } else if (letter == "ق") {
//       result = "G";
//     } else if (letter == "ك") {
//       result = "K";
//     } else if (letter == "ل") {
//       result = "L";
//     } else if (letter == "م") {
//       result = "Z";
//     } else if (letter == "ن") {
//       result = "N";
//     } else if (letter == "ه") {
//       result = "H";
//     } else if (letter == "و") {
//       result = "U";
//     } else if (letter == "ى") {
//       result = "V";
//     } else {
//       result = " ";
//     }
//     return result;
//   }
//
//   String convertNumbers(number) {
//     String result = "";
//     if (number == "0") {
//       result = "٠";
//     } else if (number == "1") {
//       result = "١";
//     } else if (number == "2") {
//       result = "٢";
//     } else if (number == "3") {
//       result = "٣";
//     } else if (number == "4") {
//       result = "٤";
//     } else if (number == "5") {
//       result = "٥";
//     } else if (number == "6") {
//       result = "٦";
//     } else if (number == "7") {
//       result = "٧";
//     } else if (number == "8") {
//       result = "٨";
//     } else if (number == "9") {
//       result = "٩";
//     }
//     return result;
//   }
// }
