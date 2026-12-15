import 'package:flutter/material.dart';

class Mytextfield extends StatelessWidget {
  const Mytextfield({
    super.key,
    required this._hintText,
    required this._obscureText,
  });

  final String _hintText;
  final bool _obscureText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: TextField(
        obscureText: _obscureText, // 비밀번호 보안기능 사용 여부
        decoration: InputDecoration(
          // 입력 공간 꾸미기
          enabledBorder: OutlineInputBorder(
            // 입력 공간이 활성화 되어 있지만 포커스되어 있지 않는 경우 테두리 스타일
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            // 입력 공간이 활성화 되어 있고, 포커스되어 있는 경우 테두리 스타일
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          fillColor: Colors.grey.shade200, // 입력을 받는 구간의 기본 색
          filled: true,
          hintText: _hintText,
          hintStyle: TextStyle(color: Colors.grey[500]),
        ),
      ),
    );
  }
}
