import 'package:flutter/material.dart';
import 'package:flutter_game_hangman/utilities/constants.dart';

class ActionButton extends StatelessWidget {
  const ActionButton(
      {super.key,
      required this.buttonTitle,
      required this.bgRes,
      this.onPress});

  final VoidCallback? onPress;
  final String buttonTitle;
  final String bgRes;

  @override
  Widget build(BuildContext context) {
    // return RaisedButton(
    //   elevation: 3.0,
    //   color: kActionButtonColor,
    //   highlightColor: kActionButtonHighlightColor,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.circular(10),
    //   ),
    //   onPressed: onPress,
    //   child: Text(
    //     buttonTitle,
    //     style: kActionButtonTextStyle,
    //   ),
    // );
    return GestureDetector(
      /*style: ElevatedButton.styleFrom(
        foregroundColor: kActionButtonHighlightColor,
        backgroundColor: kActionButtonColor,
        elevation: 3.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),*/
      onTap: onPress,
      child: Container(
        width: 269,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Image.asset(
              bgRes,
              package: 'flutter_game_hangman',
            ).image,
            scale: 3,
            centerSlice: Rect.fromLTWH(50, 18, 1, 6),
          ),
        ),
        child: Text(
          buttonTitle,
          style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontFamily: 'Trim',
                fontWeight: FontWeight.w600,
                height: 1.25,
                shadows: [
                  Shadow(
                    offset: Offset(0, 1),
                    blurRadius: 0,
                    color: Color(0xFF0043B8).withOpacity(0.50),
                  )
                ],
              ) ??
              kActionButtonTextStyle,
        ),
      ),
    );
  }
}
