import 'package:flutter/material.dart';
import 'package:flutter_animate_plus/flutter_animate.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final String _assetsPath = "assets/";
  final String _assetsImagesPath = "images/";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              Image.asset(
                    "$_assetsPath${_assetsImagesPath}codingchef.png",
                    width: 150,
                    height: 150,
                  )
                  .animate() // 정방향으로 애니메이션 한번 실행
                  .fade() // 통합 페이드 기능, 아무 설정이 없으므로 fadeIn()이 실행
                  .slideY(begin: -3, end: 0) // 위에서 아래로 슬라이드
                  .animate(
                    onPlay: (controller) =>
                        controller.repeat(), // 정방향으로 애니메이션 반복 실행
                  )
                  .shake(
                    // Z축 기준으로 흔들기
                    hz: 4, // 초당 4번
                    curve: Curves.easeInOutCubic, // 커브 설정
                    duration: 1800.ms, // 1.8초 동안 실행
                  ),
              const SizedBox(height: 5),
              Text(
                    "반갑습니다!",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                  .animate() // 정방향으로 애니메이션 한번 실행
                  .fade(delay: 500.ms) // 0.5초 딜레이 후 fadeIn() 실행
                  .slideX(begin: -2, end: 0) // 왼쪽에서 오른쪽으로 슬라이드
                  .tint(
                    color: Colors.purple,
                    delay: 1000.ms,
                  ), // 글자 색을 1초에 걸쳐 보라색으로 변경
              const SizedBox(height: 5),
              Text("진행하시려면 로그인하세요", style: TextStyle(color: Colors.grey[700]))
                  .animate() // 정방향으로 애니메이션 한번 실행
                  .fade(delay: 500.ms) // 0.5초 딜레이 후 fadeIn() 실행
                  .slideX(begin: 2, end: 0), // 오른쪽에서 왼쪽으로 슬라이드
              const SizedBox(height: 25),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: TextField(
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
                    hintText: "유저 이름",
                    hintStyle: TextStyle(color: Colors.grey[500]),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: TextField(
                  obscureText: true, // 비밀번호 보안기능 활성화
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
                    hintText: "비밀번호",
                    hintStyle: TextStyle(color: Colors.grey[500]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
