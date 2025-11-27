import 'package:flutter/material.dart';

void main() {
  runApp(const DrinkApp());
}

class DrinkApp extends StatelessWidget {
  const DrinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '맥주 검색 app',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF6FF),
        primaryColor: const Color(0xFF8000C9),
        useMaterial3: false,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

// 페이지 인덱스 정의
// 0: 메인 (카테고리 동그라미 화면)
// 1: 찜 목록
// 2: 설정
// 3: 맥주 검색
// 4: 전통주 검색
class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // bottom nav
  void _onBottomTap(int index) {
    setState(() {
      if (index == 0) {
        _selectedIndex = 0; // 메인
      } else if (index == 1) {
        _selectedIndex = 1; // 찜
      } else if (index == 2) {
        _selectedIndex = 2; // 설정
      }
    });
  }

  // 드로어 또는 메인 버튼에서 특정 페이지로 이동
  void _goTo(int page) {
    Navigator.of(context).maybePop();
    setState(() {
      _selectedIndex = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color purple = const Color(0xFF8000C9);

    // body 선택
    Widget body;
    switch (_selectedIndex) {
      case 0:
        body = MainPage(onNavigate: _goTo);
        break;
      case 1:
        body = const WishPage();
        break;
      case 2:
        body = const SettingsPage();
        break;
      case 3:
        body = const BeerPage();
        break;
      case 4:
        body = const TradPage();
        break;
      default:
        body = MainPage(onNavigate: _goTo);
    }


    int bottomIndex;
    if (_selectedIndex == 1) {
      bottomIndex = 1;
    } else if (_selectedIndex == 2) {
      bottomIndex = 2;
    } else {
      bottomIndex = 0;
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF6FF),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          '검색 앱',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
      ),
      drawer: Drawer(
        child: Container(
          color: const Color(0xFFFFF6FF),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    '메뉴',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // 검색 그룹
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Text(
                  '검색',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.local_drink),
                title: const Text('맥주 검색'),
                onTap: () {
                  Navigator.pop(context); // drawer 닫기
                  _goTo(3);
                },
              ),
              ListTile(
                leading: const Icon(Icons.liquor),
                title: const Text('전통주 검색'),
                onTap: () {
                  Navigator.pop(context);
                  _goTo(4);
                },
              ),

              const Divider(),

              ListTile(
                leading: const Icon(Icons.favorite),
                title: const Text('찜 목록'),
                onTap: () {
                  Navigator.pop(context);
                  _goTo(1);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('설정'),
                onTap: () {
                  Navigator.pop(context);
                  _goTo(2);
                },
              ),
            ],
          ),
        ),
      ),
      body: body,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        selectedItemColor: purple,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        onTap: _onBottomTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: '검색',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: '찜',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: '설정',
          ),
        ],
      ),
    );
  }
}

// ======================= 페이지들 =======================

// 각각의 버튼 - 페이지 연결
class MainPage extends StatelessWidget {
  final void Function(int pageIndex) onNavigate;
  const MainPage({super.key, required this.onNavigate});

  Widget circleButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        width: 160,
        height: 180,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 14,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF4A148C),
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 24),
          const Text(
            'Search your Drink!',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            children: [
              circleButton(
                label: 'Beer',
                onTap: () => onNavigate(3),
              ),
              circleButton(
                label: 'Traditional',
                onTap: () => onNavigate(4),
              ),
              circleButton(
                label: 'Wish',
                onTap: () => onNavigate(1),
              ),
              circleButton(
                label: 'Settings',
                onTap: () => onNavigate(2),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 찜 페이지
class WishPage extends StatelessWidget {
  const WishPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wishItems = ['name1', 'name2', 'name3'];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Center(
          child: Text(
            '찜 목록',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        for (final item in wishItems)
          Card(
            child: ListTile(
              title: Text(item),
              trailing: const Icon(Icons.favorite, color: Colors.purple),
            ),
          ),
      ],
    );
  }
}

// 설정 페이지
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Center(
          child: Text(
            '설정 페이지',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(height: 16),
        ListTile(
          leading: Icon(Icons.brightness_6),
          title: Text('설정 뭐하지'),
          subtitle: Text('설정을설명함'),
        ),
        ListTile(
          leading: Icon(Icons.notifications),
          title: Text('알림 설정'),
          subtitle: Text('신규 술 정보 알림 받기'),
        ),
        ListTile(
          leading: Icon(Icons.delete_forever),
          title: Text('-'),
          subtitle: Text('-'),
        ),
      ],
    );
  }
}

// ======================= 맥주 검색 페이지 =======================


class BeerPage extends StatelessWidget {
  const BeerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 컨트롤러는 지금 기능x (로컬로 선언만 해둠 )
    final TextEditingController _searchController = TextEditingController();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 검색 바 영역
        Row(
          children: [
            Expanded(
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: '설명하는 텍스트 공간',
                    hintStyle: TextStyle(
                      color: Colors.black38,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                //검색 구현 들어갈 부분
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('검색'),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 결과 영역 박스
        Container(
          height: 300, // 그냥 박스 공간
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              Text(
                '검색 결과',
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              ListTile(
                leading: Icon(Icons.local_drink),
                title: Text('result 값'),
                subtitle: Text('값에대한 설명'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.local_drink),
                title: Text('result 값'),
                subtitle: Text('값에대한 설명'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.local_drink),
                title: Text('result 값'),
                subtitle: Text('값에대한 설명'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ======================= 전통주 검색 페이지 =======================
//
// 요구사항:
// - 옵션1 / 옵션2 / 옵션3 을 표시
// - 각 옵션 옆에 태그를 고르는 박스 (스크롤 가능 영역처럼 보이는 Container)
// - 아래에 검색 버튼
// - 그 아래 큰 결과 영역 박스
class TradPage extends StatelessWidget {
  const TradPage({super.key});

  Widget _optionSelector(String label, List<String> tags) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 옵션 라벨
        SizedBox(
          width: 60,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 8),

        // 태그 선택 영역 (스크롤 가능한 박스처럼)
        Expanded(
          child: Container(
            height: 70,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final t in tags)
                  Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE7F6), // 연보라칸 느낌
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.purple.shade200),
                    ),
                    child: Text(
                      t,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // 예시 태그
    final opt1Tags = ['탁주', '약주', '청주', '증류주'];
    final opt2Tags = ['달달한', '깔끔한', '탄산감', '구수한'];
    final opt3Tags = ['5~10%', '10~15%', '15~20%'];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 옵션들
        _optionSelector('옵션1', opt1Tags),
        const SizedBox(height: 12),
        _optionSelector('옵션2', opt2Tags),
        const SizedBox(height: 12),
        _optionSelector('옵션3', opt3Tags),

        const SizedBox(height: 16),

        // 검색 버튼
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: () {
              // 검색 기능 구현
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('검색'),
          ),
        ),

        const SizedBox(height: 16),

        // 결과 박스 (큰 영역)
        Container(
          height: 260,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: const [
              Text(
                '검색 결과',
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              ListTile(
                leading: Icon(Icons.liquor),
                title: Text('result 값'),
                subtitle: Text('값에대한 설명'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.liquor),
                title: Text('result 값'),
                subtitle: Text('값에대한 설명'),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.liquor),
                title: Text('result 값'),
                subtitle: Text('값에대한 설명'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
