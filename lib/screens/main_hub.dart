import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:vegasverse/models/user_model.dart';
import 'package:vegasverse/models/transaction_manager.dart';
import 'package:vegasverse/screens/profile_screen.dart';
import 'package:vegasverse/screens/game_selection_screen.dart';
import 'package:vegasverse/widgets/game_card.dart';
import 'package:vegasverse/services/image_service.dart';
import 'package:vegasverse/services/matchmaking_service.dart';

class MainHub extends StatefulWidget {
  const MainHub({super.key});

  @override
  State<MainHub> createState() => _MainHubState();
}

class _MainHubState extends State<MainHub> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;

  final List<GameInfo> _games = [
    GameInfo(
      name: 'Blackjack',
      subtitle: '3D Table • Side Bets • Live Dealer',
      imageUrl: 'assets/images/games/blackjack.svg',
      gradient: const [Color(0xFFFF006E), Color(0xFFFF4081)],
      minBet: 10,
    ),
    GameInfo(
      name: 'Roulette',
      subtitle: 'European • 3D Wheel • Live Spin',
      imageUrl: 'assets/images/games/roulette.svg',
      gradient: const [Color(0xFFFF073A), Color(0xFFFF4081)],
      minBet: 5,
    ),
    GameInfo(
      name: 'Baccarat',
      subtitle: 'Punto Banco • 3D Cards • Auto Deal',
      imageUrl: 'assets/images/games/baccarat.svg',
      gradient: const [Color(0xFF00F5FF), Color(0xFF0080FF)],
      minBet: 25,
    ),
    GameInfo(
      name: 'Poker',
      subtitle: 'Texas Hold\'em • 6 Players • Tournament',
      imageUrl: 'assets/images/games/poker.svg',
      gradient: const [Color(0xFF00F5FF), Color(0xFF0080FF)],
      minBet: 50,
    ),
    GameInfo(
      name: 'Coming Soon',
      subtitle: 'More Games • Updates • Features',
      imageUrl: '',
      gradient: const [Color(0xFF666666), Color(0xFF999999)],
      minBet: 0,
      isComingSoon: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildWelcomeSection(),
                  const SizedBox(height: 30),
                  _buildGameCarousel(),
                  const SizedBox(height: 30),
                  _buildQuickActions(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      floating: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      elevation: 0,
      toolbarHeight: 80,
      flexibleSpace: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFFFF006E), Color(0xFF00F5FF)],
              ).createShader(bounds),
              child: const Icon(
                Icons.casino,
                size: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'BET & PLAY',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 28,
                foreground: Paint()
                  ..shader = const LinearGradient(
                    colors: [Color(0xFFFF006E), Color(0xFF00F5FF)],
                  ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
              ),
            ),
            const Spacer(),
            _buildBalanceChips(),
            const SizedBox(width: 8),
            _buildProfileButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceChips() {
    return Consumer<TransactionManager>(
      builder: (context, transactionManager, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFFD700), width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.monetization_on, color: Color(0xFFFFD700), size: 12),
                  const SizedBox(width: 3),
                  Text(
                    '\$${transactionManager.credits}',
                    style: const TextStyle(
                      color: Color(0xFFFFD700),
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF00F5FF).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF00F5FF), width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.diamond, color: Color(0xFF00F5FF), size: 12),
                  const SizedBox(width: 3),
                  Text(
                    '${transactionManager.gems}',
                    style: const TextStyle(
                      color: Color(0xFF00F5FF),
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfileButton() {
    return Consumer<UserModel>(
      builder: (context, userModel, child) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: ClipOval(
              child: ImageService.buildAvatarImage(
                userModel.avatar,
                width: 40,
                height: 40,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWelcomeSection() {
    return Consumer<UserModel>(
      builder: (context, userModel, child) {
        return AnimationConfiguration.synchronized(
          child: FadeInAnimation(
            child: SlideAnimation(
              verticalOffset: 30,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back,',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                    Text(
                      userModel.username,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Level ${userModel.level}',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${userModel.xp} XP',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF00F5FF),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameCarousel() {
    return SizedBox(
      height: 280,
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() => _currentPage = index);
        },
        itemCount: _games.length,
        itemBuilder: (context, index) {
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 600),
            child: SlideAnimation(
              horizontalOffset: 100,
              child: FadeInAnimation(
                child: GameCard(
                  game: _games[index],
                  isActive: index == _currentPage,
                  onTap: () => _handleGameTap(_games[index]),
                  onRulesTap: () => _showGameRules(_games[index]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          AnimationLimiter(
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.8,
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 400),
                childAnimationBuilder: (widget) => SlideAnimation(
                  verticalOffset: 50,
                  child: FadeInAnimation(child: widget),
                ),
                children: [
                  _buildQuickActionCard(
                    title: 'Quick Match',
                    subtitle: 'Find a table',
                    icon: Icons.flash_on,
                    colors: const [Color(0xFFFF006E), Color(0xFFFF4081)],
                    onTap: () => _handleQuickMatch(),
                  ),
                  Consumer<TransactionManager>(
                    builder: (context, transactionManager, child) {
                      final canClaim = transactionManager.getTimeUntilNextBonus() == 'now';
                      return _buildQuickActionCard(
                        title: 'Daily Bonus',
<<<<<<< HEAD
                        subtitle: canClaim ? 'Claim now' : 'Claimed',
=======
                        subtitle: canClaim ? 'Claim rewards' : 'Claimed',
>>>>>>> 6e97e830ee4c3cf3b618fa980838ab77e2f97a3d
                        icon: Icons.card_giftcard,
                        colors: canClaim 
                            ? const [Color(0xFFFFD700), Color(0xFFFFA000)]
                            : const [Color(0xFF666666), Color(0xFF999999)],
                        onTap: canClaim ? () => _handleDailyBonus() : null,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> colors,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _handleGameTap(GameInfo game) {
    if (game.isComingSoon) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This game is coming soon! Stay tuned.'),
          backgroundColor: Color(0xFFFF006E),
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GameSelectionScreen(game: game),
      ),
    );
  }

  void _showGameRules(GameInfo game) {
    // Show rules modal
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                '${game.name} Rules',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  _getGameRules(game.name),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleQuickMatch() {
    _showMatchmakingDialog();
  }
  
  void _showMatchmakingDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Quick Match',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildMatchmakingOption(
                      title: 'Online Match',
                      subtitle: 'Play with real players worldwide',
                      icon: Icons.public,
                      color: const Color(0xFF00F5FF),
                      onTap: () => _startMatchmaking(GameMode.online),
                    ),
                    const SizedBox(height: 16),
                    _buildMatchmakingOption(
                      title: 'Offline Match',
                      subtitle: 'Play against AI opponents',
                      icon: Icons.computer,
                      color: const Color(0xFFFFD700),
                      onTap: () => _startMatchmaking(GameMode.offline),
                    ),
                    const SizedBox(height: 16),
                    _buildMatchmakingOption(
                      title: 'Practice Mode',
                      subtitle: 'Learn the game without betting',
                      icon: Icons.school,
                      color: const Color(0xFF00FF80),
                      onTap: () => _startMatchmaking(GameMode.practice),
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
  
  Widget _buildMatchmakingOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 20),
          ],
        ),
      ),
    );
  }
  
  void _startMatchmaking(GameMode mode) {
    Navigator.pop(context); // Close dialog
    
    // Start matchmaking
    final matchmakingService = Provider.of<MatchmakingService>(context, listen: false);
    matchmakingService.startMatchmaking(
      mode: mode,
      gameType: 'Blackjack', // Default game
      minBet: 10,
      maxBet: 1000,
      playerCount: 4,
    );
    
    // Show matchmaking status
    _showMatchmakingStatus(matchmakingService);
  }
  
  void _showMatchmakingStatus(MatchmakingService matchmakingService) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Consumer<MatchmakingService>(
        builder: (context, service, child) {
          return AlertDialog(
            backgroundColor: Theme.of(context).colorScheme.surface,
            title: Text(
              service.status == MatchmakingStatus.searching 
                  ? 'Searching for Players...' 
                  : 'Match Found!',
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (service.status == MatchmakingStatus.searching) ...[
                  const CircularProgressIndicator(),
                  const SizedBox(height: 20),
                  const Text('Looking for opponents...'),
                ] else if (service.status == MatchmakingStatus.found) ...[
                  Text('Found ${service.players.length} players!'),
                  const SizedBox(height: 10),
                  ...service.players.map((player) => ListTile(
                    leading: CircleAvatar(
                      child: ImageService.buildAvatarImage(player.avatar, width: 32, height: 32),
                    ),
                    title: Text(player.username),
                    subtitle: Text('Level ${player.level}'),
                    trailing: Text('\$${player.betAmount}'),
                  )),
                ],
              ],
            ),
            actions: [
              if (service.status == MatchmakingStatus.searching)
                TextButton(
                  onPressed: () {
                    service.cancelMatchmaking();
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel'),
                ),
              if (service.status == MatchmakingStatus.found)
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    // Navigate to game
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Game starting...'),
                        backgroundColor: Color(0xFF00F5FF),
                      ),
                    );
                  },
                  child: const Text('Join Game'),
                ),
            ],
          );
        },
      ),
    );
  }

  void _handleDailyBonus() async {
    try {
      final transactionManager = context.read<TransactionManager>();
      final userModel = context.read<UserModel>();
      
      final canClaim = await transactionManager.canClaimDailyBonus();
      
      if (canClaim) {
        await transactionManager.claimDailyBonus();
        userModel.addXP(50); // Bonus XP pour le bonus quotidien
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Daily bonus claimed! +200 Credits +50 XP'),
            backgroundColor: Color(0xFFFFD700),
          ),
        );
      } else {
        final timeRemaining = transactionManager.getTimeUntilNextBonus();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Daily bonus available in $timeRemaining'),
            backgroundColor: const Color(0xFFFF073A),
          ),
        );
      }
    } catch (e) {
      // Gestion d'erreur en cas de problème
      debugPrint('Erreur lors de la récupération du bonus: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur lors de la récupération du bonus. Veuillez réessayer.'),
          backgroundColor: const Color(0xFFFF073A),
        ),
      );
    }
  }

  String _getGameRules(String gameName) {
    switch (gameName) {
      case 'Blackjack':
        return '''
Blackjack Rules:

OBJECTIVE: Get as close to 21 as possible without going over, while beating the dealer's hand.

CARD VALUES:
• Aces = 1 or 11 (whichever is better)
• Face cards = 10
• Number cards = Face value

GAMEPLAY:
1. Place your bet on the main hand
2. Optional: Place side bets (Perfect Pairs, 21+3)
3. Receive 2 cards face up
4. Dealer gets 1 card up, 1 card down
5. Choose your action: Hit, Stand, Double, or Split

SIDE BETS:
• Perfect Pairs: Your first 2 cards are a pair
• 21+3: Your 2 cards + dealer's up card make a poker hand
• Bet Behind: Bet on another player's hand

PAYOUTS:
• Blackjack (21 with 2 cards): 3:2
• Regular win: 1:1
• Insurance: 2:1
• Side bets: Varies by combination
        ''';
      case 'Roulette':
        return '''
Roulette Rules:

OBJECTIVE: Predict where the ball will land on the spinning wheel.

WHEEL: European style with numbers 0-36 (single zero).

BET TYPES:
• Straight up: Single number (35:1)
• Split: Two adjacent numbers (17:1)
• Street: Three numbers in a row (11:1)
• Corner: Four numbers (8:1)
• Red/Black: Color bet (1:1)
• Odd/Even: Parity bet (1:1)
• High/Low: 1-18 or 19-36 (1:1)

GAMEPLAY:
1. Place chips on desired betting areas
2. Dealer spins the wheel and drops the ball
3. Ball settles in a numbered pocket
4. Winning bets are paid according to odds
5. Losing bets are collected
        ''';
      case 'Baccarat':
        return '''
Baccarat Rules:

OBJECTIVE: Bet on which hand will be closest to 9 - Player, Banker, or Tie.

CARD VALUES:
• Aces = 1
• 2-9 = Face value
• 10, J, Q, K = 0

SCORING: Only the rightmost digit counts (e.g., 15 = 5).

GAMEPLAY:
1. Place bet on Player, Banker, or Tie
2. Two cards dealt to Player and Banker
3. Third card rules applied automatically
4. Hand closest to 9 wins

PAYOUTS:
• Player win: 1:1
• Banker win: 1:1 (5% commission)
• Tie: 8:1

THIRD CARD RULES:
Automatic based on traditional Punto Banco rules.
        ''';
      case 'Poker':
        return '''
Texas Hold'em Poker Rules:

OBJECTIVE: Make the best 5-card hand using your 2 hole cards and 5 community cards.

HAND RANKINGS (High to Low):
1. Royal Flush
2. Straight Flush
3. Four of a Kind
4. Full House
5. Flush
6. Straight
7. Three of a Kind
8. Two Pair
9. One Pair
10. High Card

GAMEPLAY:
1. Each player gets 2 hole cards
2. Pre-flop betting round
3. Flop: 3 community cards revealed
4. Second betting round
5. Turn: 4th community card
6. Third betting round
7. River: 5th community card
8. Final betting round
9. Showdown

BETTING OPTIONS:
• Fold, Check, Bet, Call, Raise, All-in
        ''';
      default:
        return 'Game rules will be available soon!';
    }
  }
}

class GameInfo {
  final String name;
  final String subtitle;
  final String imageUrl;
  final List<Color> gradient;
  final int minBet;
  final bool isComingSoon;

  GameInfo({
    required this.name,
    required this.subtitle,
    required this.imageUrl,
    required this.gradient,
    required this.minBet,
    this.isComingSoon = false,
  });
}