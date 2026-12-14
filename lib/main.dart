import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const CampusConnectApp());
}

const _seedColor = Color(0xFF3657C8);
const _screenPadding = EdgeInsets.fromLTRB(20, 16, 20, 32);

class Conversation {
  const Conversation({
    required this.name,
    required this.initials,
    required this.preview,
    required this.time,
    required this.avatarColor,
  });

  final String name;
  final String initials;
  final String preview;
  final String time;
  final Color avatarColor;
}

class Profile {
  const Profile({
    required this.name,
    required this.email,
    required this.initials,
    required this.bio,
    required this.avatarColor,
  });

  final String name;
  final String email;
  final String initials;
  final String bio;
  final Color avatarColor;
}

const sampleConversations = <Conversation>[
  Conversation(
    name: 'Avery Santos',
    initials: 'AS',
    preview: 'The design critique starts at 2:00 PM in Room 204.',
    time: '9:42 AM',
    avatarColor: Color(0xFFE3B341),
  ),
  Conversation(
    name: 'Jordan Lee',
    initials: 'JL',
    preview: 'I uploaded the notes from our research meeting.',
    time: 'Yesterday',
    avatarColor: Color(0xFF63A375),
  ),
  Conversation(
    name: 'Mika Reyes',
    initials: 'MR',
    preview: 'Thanks! I will bring the extra presentation cards.',
    time: 'Yesterday',
    avatarColor: Color(0xFFDB7B72),
  ),
  Conversation(
    name: 'Noah Williams',
    initials: 'NW',
    preview: 'Do you want to rehearse the demo after class?',
    time: 'Mon',
    avatarColor: Color(0xFF7C88D9),
  ),
  Conversation(
    name: 'Priya Kapoor',
    initials: 'PK',
    preview: 'The library has an open study table near the windows.',
    time: 'Sun',
    avatarColor: Color(0xFFB47BC5),
  ),
  Conversation(
    name: 'Sam Carter',
    initials: 'SC',
    preview: 'See you at the student lounge later!',
    time: 'Sat',
    avatarColor: Color(0xFF5E9BCB),
  ),
];

const sampleProfile = Profile(
  name: 'Maya Chen',
  email: 'maya.chen@campus.example',
  initials: 'MC',
  bio:
      'A curious computer science student who enjoys turning small ideas '
      'into useful, welcoming experiences for her campus community.',
  avatarColor: Color(0xFF3657C8),
);

class CampusConnectApp extends StatelessWidget {
  const CampusConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: _seedColor);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus Connect',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.surface,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

void _pushPage(BuildContext context, Widget page) {
  Navigator.of(context)
      .push<void>(MaterialPageRoute<void>(builder: (_) => page));
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      key: const Key('home-screen'),
      appBar: AppBar(
        title: const Text('Campus Connect'),
        actions: [
          IconButton(
            tooltip: 'Open profile',
            onPressed: () => _pushPage(context, const ProfileScreen()),
            icon: const Icon(Icons.account_circle_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: const AppDrawer(),
      body: SafeArea(
        child: ListView(
          padding: _screenPadding,
          children: [
            Text(
              'Good morning, Maya',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Stay close to the people and moments that make campus feel like home.',
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 24),
            _WelcomeCard(colorScheme: colorScheme),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Quick access',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '2 destinations',
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _HomeDestinationCard(
              key: const Key('home-messages-card'),
              icon: Icons.forum_outlined,
              iconBackground: colorScheme.primaryContainer,
              iconColor: colorScheme.onPrimaryContainer,
              title: 'Messages',
              subtitle: 'Catch up with your study group',
              onTap: () => _pushPage(context, const MessagesScreen()),
            ),
            const SizedBox(height: 12),
            _HomeDestinationCard(
              key: const Key('home-profile-card'),
              icon: Icons.person_outline,
              iconBackground: colorScheme.secondaryContainer,
              iconColor: colorScheme.onSecondaryContainer,
              title: 'My profile',
              subtitle: 'View your sample student profile',
              onTap: () => _pushPage(context, const ProfileScreen()),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Open messages',
        onPressed: () => _pushPage(context, const MessagesScreen()),
        child: const Icon(Icons.chat_bubble_outline),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      color: colorScheme.primary,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A little space for big ideas.',
                    style: textTheme.titleLarge?.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Explore the sample flows below and see how each screen connects.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimary.withValues(alpha: 0.9),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            CircleAvatar(
              radius: 28,
              backgroundColor: colorScheme.onPrimary.withValues(alpha: 0.16),
              foregroundColor: colorScheme.onPrimary,
              child: const Icon(Icons.school_outlined, size: 28),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeDestinationCard extends StatelessWidget {
  const _HomeDestinationCard({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: iconBackground,
          foregroundColor: iconColor,
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _openDestination(BuildContext context, Widget page) {
    Navigator.pop(context);
    _pushPage(context, page);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(color: colorScheme.primary),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: colorScheme.onPrimary,
                  foregroundColor: colorScheme.primary,
                  child: const Text(
                    'CC',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Campus Connect',
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Student hub demo',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text(
              'Navigate',
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ListTile(
            key: const Key('drawer-home'),
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            selected: true,
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            key: const Key('drawer-messages'),
            leading: const Icon(Icons.forum_outlined),
            title: const Text('Messages'),
            onTap: () => _openDestination(context, const MessagesScreen()),
          ),
          ListTile(
            key: const Key('drawer-profile'),
            leading: const Icon(Icons.person_outline),
            title: const Text('Profile'),
            onTap: () => _openDestination(context, const ProfileScreen()),
          ),
          const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Built for learning Flutter UI basics',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('messages-screen'),
      appBar: AppBar(title: const Text('Messages')),
      body: ListView.separated(
        padding: _screenPadding,
        itemCount: sampleConversations.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final conversation = sampleConversations[index];
          return _ConversationTile(conversation: conversation);
        },
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: conversation.avatarColor,
          foregroundColor: Colors.white,
          child: Text(
            conversation.initials,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                conversation.name,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              conversation.time,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            conversation.preview,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Sample conversation with ${conversation.name}'),
            ),
          );
        },
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      key: const Key('profile-screen'),
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: ListView(
          padding: _screenPadding,
          children: [
            Center(
              child: CircleAvatar(
                radius: 52,
                backgroundColor: sampleProfile.avatarColor,
                foregroundColor: Colors.white,
                child: Text(
                  sampleProfile.initials,
                  style: textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                sampleProfile.name,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(
                sampleProfile.email,
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 28),
            Card(
              margin: EdgeInsets.zero,
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About Maya',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      sampleProfile.bio,
                      style: textTheme.bodyLarge?.copyWith(height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
