import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:vegasverse/models/user_model.dart';

enum MatchmakingStatus {
  idle,
  searching,
  found,
  connecting,
  failed,
}

enum GameMode {
  online,
  offline,
  practice,
}

class MatchmakingService extends ChangeNotifier {
  MatchmakingStatus _status = MatchmakingStatus.idle;
  GameMode _currentMode = GameMode.offline;
  Timer? _searchTimer;
  Timer? _matchTimer;
  
  // Matchmaking data
  String? _currentMatchId;
  List<Player> _players = [];
  int _minPlayers = 2;
  int _maxPlayers = 6;
  
  // Getters
  MatchmakingStatus get status => _status;
  GameMode get currentMode => _currentMode;
  String? get currentMatchId => _currentMatchId;
  List<Player> get players => _players;
  int get minPlayers => _minPlayers;
  int get maxPlayers => _maxPlayers;
  
  // Start matchmaking
  Future<void> startMatchmaking({
    required GameMode mode,
    required String gameType,
    int minBet = 10,
    int maxBet = 1000,
    int playerCount = 2,
  }) async {
    _currentMode = mode;
    _minPlayers = playerCount;
    _status = MatchmakingStatus.searching;
    notifyListeners();
    
    switch (mode) {
      case GameMode.online:
        await _startOnlineMatchmaking(gameType, minBet, maxBet);
        break;
      case GameMode.offline:
        await _startOfflineMatchmaking(gameType, minBet, maxBet);
        break;
      case GameMode.practice:
        await _startPracticeMode(gameType);
        break;
    }
  }
  
  // Online matchmaking
  Future<void> _startOnlineMatchmaking(String gameType, int minBet, int maxBet) async {
    // Simulate online search
    _searchTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_status == MatchmakingStatus.searching) {
        _simulateOnlineSearch(gameType, minBet, maxBet);
      }
    });
    
    // Auto-find match after 10 seconds (simulation)
    _matchTimer = Timer(const Duration(seconds: 10), () {
      if (_status == MatchmakingStatus.searching) {
        _createOnlineMatch(gameType, minBet, maxBet);
      }
    });
  }
  
  // Offline matchmaking
  Future<void> _startOfflineMatchmaking(String gameType, int minBet, int maxBet) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // Create AI players
    _players = _generateAIPlayers(gameType, minBet, maxBet);
    _currentMatchId = _generateMatchId();
    _status = MatchmakingStatus.found;
    notifyListeners();
  }
  
  // Practice mode
  Future<void> _startPracticeMode(String gameType) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // Single player practice
    _players = [_generatePracticePlayer(gameType)];
    _currentMatchId = _generateMatchId();
    _status = MatchmakingStatus.found;
    notifyListeners();
  }
  
  // Simulate online search
  void _simulateOnlineSearch(String gameType, int minBet, int maxBet) {
    // Simulate finding players
    if (Random().nextDouble() < 0.3) { // 30% chance to find players
      _createOnlineMatch(gameType, minBet, maxBet);
    }
  }
  
  // Create online match
  void _createOnlineMatch(String gameType, int minBet, int maxBet) {
    _searchTimer?.cancel();
    _matchTimer?.cancel();
    
    _players = _generateOnlinePlayers(gameType, minBet, maxBet);
    _currentMatchId = _generateMatchId();
    _status = MatchmakingStatus.found;
    notifyListeners();
  }
  
  // Generate AI players for offline mode
  List<Player> _generateAIPlayers(String gameType, int minBet, int maxBet) {
    List<Player> aiPlayers = [];
    
    // Add current user
    aiPlayers.add(Player(
      id: 'user_001',
      username: 'Player651',
      avatar: 0,
      level: 1,
      credits: 1000,
      isAI: false,
      betAmount: minBet,
    ));
    
    // Generate AI opponents
    for (int i = 1; i < _minPlayers; i++) {
      aiPlayers.add(Player(
        id: 'ai_${i.toString().padLeft(3, '0')}',
        username: _generateAIName(),
        avatar: Random().nextInt(8),
        level: Random().nextInt(10) + 1,
        credits: Random().nextInt(5000) + 500,
        isAI: true,
        betAmount: minBet + Random().nextInt(maxBet - minBet),
      ));
    }
    
    return aiPlayers;
  }
  
  // Generate online players
  List<Player> _generateOnlinePlayers(String gameType, int minBet, int maxBet) {
    List<Player> onlinePlayers = [];
    
    // Add current user
    onlinePlayers.add(Player(
      id: 'user_001',
      username: 'Player651',
      avatar: 0,
      level: 1,
      credits: 1000,
      isAI: false,
      betAmount: minBet,
    ));
    
    // Generate online opponents (simulated)
    for (int i = 1; i < _minPlayers; i++) {
      onlinePlayers.add(Player(
        id: 'online_${i.toString().padLeft(3, '0')}',
        username: _generateOnlineName(),
        avatar: Random().nextInt(8),
        level: Random().nextInt(15) + 1,
        credits: Random().nextInt(10000) + 1000,
        isAI: false,
        betAmount: minBet + Random().nextInt(maxBet - minBet),
      ));
    }
    
    return onlinePlayers;
  }
  
  // Generate practice player
  Player _generatePracticePlayer(String gameType) {
    return Player(
      id: 'user_001',
      username: 'Player651',
      avatar: 0,
      level: 1,
      credits: 1000,
      isAI: false,
      betAmount: 0, // No betting in practice
    );
  }
  
  // Generate AI names
  String _generateAIName() {
    List<String> prefixes = ['AI', 'Bot', 'CPU', 'Computer'];
    List<String> suffixes = ['Player', 'Gamer', 'Pro', 'Master', 'Champion'];
    
    String prefix = prefixes[Random().nextInt(prefixes.length)];
    String suffix = suffixes[Random().nextInt(suffixes.length)];
    int number = Random().nextInt(999) + 1;
    
    return '$prefix$suffix$number';
  }
  
  // Generate online names
  String _generateOnlineName() {
    List<String> prefixes = ['Cool', 'Pro', 'Elite', 'Vegas', 'Lucky', 'Royal'];
    List<String> suffixes = ['Player', 'Gamer', 'Pro', 'Master', 'King', 'Queen'];
    
    String prefix = prefixes[Random().nextInt(prefixes.length)];
    String suffix = suffixes[Random().nextInt(suffixes.length)];
    int number = Random().nextInt(999) + 1;
    
    return '$prefix$suffix$number';
  }
  
  // Generate match ID
  String _generateMatchId() {
    return 'match_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(9999)}';
  }
  
  // Join match
  Future<bool> joinMatch(String matchId) async {
    if (_status == MatchmakingStatus.found) {
      _status = MatchmakingStatus.connecting;
      notifyListeners();
      
      // Simulate connection delay
      await Future.delayed(const Duration(seconds: 2));
      
      _status = MatchmakingStatus.found;
      notifyListeners();
      return true;
    }
    return false;
  }
  
  // Cancel matchmaking
  void cancelMatchmaking() {
    _searchTimer?.cancel();
    _matchTimer?.cancel();
    _status = MatchmakingStatus.idle;
    _currentMatchId = null;
    _players.clear();
    notifyListeners();
  }
  
  // Get match info
  Map<String, dynamic> getMatchInfo() {
    return {
      'matchId': _currentMatchId,
      'gameMode': _currentMode.name,
      'status': _status.name,
      'players': _players.map((p) => p.toMap()).toList(),
      'minPlayers': _minPlayers,
      'maxPlayers': _maxPlayers,
    };
  }
  
  // Dispose
  @override
  void dispose() {
    _searchTimer?.cancel();
    _matchTimer?.cancel();
    super.dispose();
  }
}

class Player {
  final String id;
  final String username;
  final int avatar;
  final int level;
  final int credits;
  final bool isAI;
  final int betAmount;
  
  Player({
    required this.id,
    required this.username,
    required this.avatar,
    required this.level,
    required this.credits,
    required this.isAI,
    required this.betAmount,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'avatar': avatar,
      'level': level,
      'credits': credits,
      'isAI': isAI,
      'betAmount': betAmount,
    };
  }
}
