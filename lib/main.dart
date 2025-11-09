import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const PortfolioApp());

class UserData {
  static const String name = 'S M Moinul Islam';
  static const String title = 'Technology Officer / Flutter Developer';
  static const String email = 'itsmoinul@gmail.com';
  static const String phone = '+8801912641402';
  static const String location = 'Khulna, Bangladesh';
  static const String about = 'Over 8+ years in IT: systems, networking, support, and technology leadership. I build practical solutions and enjoy combining technical skills with strong communication.';

  static const List<String> skills = [
    'Linux, Windows, macOS',
    'Networking (LAN/WAN, VLAN, MikroTik, Cisco)',
    'Python, Swift, C/C++',
    'Django, Spring Boot, SwiftUI',
  ];

  static const List<Map<String,String>> projects = [
    {'title':'SaforaTech', 'desc':'Corporate website & landing design (Figma).', 'url':'https://saforatech.figma.site/', 'asset':'assets/project1.png'},
    {'title':'FlowSync', 'desc':'Product/flow design and prototyping.', 'url':'https://flowsync.figma.site/', 'asset':'assets/project2.png'},
    {'title':'Admin Panel by Moinul', 'desc':'Admin dashboard design and components.', 'url':'https://adminpanelbymoinul.figma.site/', 'asset':'assets/project3.png'},
  ];
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moinul Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: const MainShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  void _onTap(int index) {
    setState(() => _currentIndex = index);
    _pageController.animateToPage(index, duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Moinul — Portfolio'),
        actions: [
          IconButton(onPressed: () => _openUrl('mailto:${UserData.email}'), icon: const Icon(Icons.email)),
          IconButton(onPressed: () => _openUrl('https://moinul.figma.site/'), icon: const Icon(Icons.link)),
        ],
      ),
      drawer: const AppDrawer(),
      body: PageView(
        controller: _pageController,
        onPageChanged: (i) => setState(() => _currentIndex = i),
        children: const [
          HomePage(),
          ProjectsPage(),
          ExperiencePage(),
          ContactPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'Projects'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Experience'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Contact'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openUrl('tel:${UserData.phone}'),
        child: const Icon(Icons.phone),
      ),
    );
  }

  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text(UserData.name),
              accountEmail: Text(UserData.email),
              currentAccountPicture: CircleAvatar(backgroundImage: AssetImage('assets/profile.png')),
            ),
            ListTile(leading: const Icon(Icons.person), title: const Text('About'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(Icons.work), title: const Text('Projects'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(Icons.history), title: const Text('Experience'), onTap: () => Navigator.pop(context)),
            const Spacer(),
            ListTile(leading: const Icon(Icons.open_in_new), title: const Text('Open Portfolio Website'), onTap: () => _openUrl('https://moinul.figma.site/')),
            ListTile(leading: const Icon(Icons.logout), title: const Text('Close'), onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }

  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const CircleAvatar(radius:48, backgroundImage: AssetImage('assets/profile.png')),
          const SizedBox(width:12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(UserData.name, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height:6),
            Text(UserData.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height:8),
            const Text(UserData.location),
            const SizedBox(height:12),
            Wrap(spacing:8, children: [
              ElevatedButton.icon(onPressed: () => _openUrl('mailto:${UserData.email}'), icon: const Icon(Icons.email), label: const Text('Email')),
              OutlinedButton.icon(onPressed: () => _openUrl('tel:${UserData.phone}'), icon: const Icon(Icons.phone), label: const Text('Call')),
            ])
          ]))
        ]),
        const SizedBox(height:20),
        Text('About', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height:8),
        const Text(UserData.about),
        const SizedBox(height:18),
        const Text('Showcase', style: TextStyle(fontSize:18,fontWeight:FontWeight.w600)),
        const SizedBox(height:8),
        // Simple slider using PageView
        SizedBox(
          height:180,
          child: PageView(
            children: UserData.projects.map((p) => ShowcaseCard(title: p['title']!, desc: p['desc']!, asset: p['asset']!)).toList(),
          ),
        ),
        const SizedBox(height:18),
        Text('Skills', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height:8),
        Wrap(spacing:8, runSpacing:8, children: UserData.skills.map((s) => Chip(label: Text(s))).toList()),
      ]),
    );
  }

  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class ShowcaseCard extends StatelessWidget {
  final String title;
  final String desc;
  final String asset;
  const ShowcaseCard({super.key, required this.title, required this.desc, required this.asset});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal:6, vertical:4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        AspectRatio(aspectRatio: 16/9, child: Image.asset(asset, fit: BoxFit.cover)),
        const SizedBox(width:10),
        Expanded(child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height:6),
            Text(desc, maxLines:3, overflow: TextOverflow.ellipsis),
          ]),
        ))
      ]),
    );
  }
}

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: UserData.projects.length,
      itemBuilder: (context, idx) {
        final p = UserData.projects[idx];
        return Card(
          child: ListTile(
            leading: Image.asset(p['asset']!, width:64, height:48, fit: BoxFit.cover),
            title: Text(p['title']!),
            subtitle: Text(p['desc']!),
            trailing: TextButton(onPressed: () => _openUrl(p['url']!), child: const Text('Open')),
          ),
        );
      },
    );
  }
}

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});
  @override
  Widget build(BuildContext context) {
    // For brevity using sample experience; edit in UserData if needed
    final experiences = [
      {'role':'Technology Officer', 'org':'Future IT Park', 'period':'Nov 2022 - Present', 'details':'Oversee planning and execution of tech services.'},
      {'role':'System Support Engineer', 'org':'250 Bedded General Hospital', 'period':'Mar 2020 - Oct 2022', 'details':'Hospital automation & monitoring.'},
    ];
    return ListView(
      padding: const EdgeInsets.all(12),
      children: experiences.map((e) => Card(
        child: ListTile(
          title: Text('${e['role']!} — ${e['org']!}'),
          subtitle: Text('${e['period']!}\n${e['details']!}'),
        ),
      )).toList(),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Contact', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height:8),
        ListTile(leading: const Icon(Icons.mail_outline), title: const Text(UserData.email), onTap: () => _openUrl('mailto:${UserData.email}')),
        ListTile(leading: const Icon(Icons.phone), title: const Text(UserData.phone), onTap: () => _openUrl('tel:${UserData.phone}')),
        const ListTile(leading: Icon(Icons.location_on), title: Text(UserData.location)),
      ]),
    );
  }

  void _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
