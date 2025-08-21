import 'package:flutter/foundation.dart';
import 'package:vegasverse/services/storage_service.dart';

class TransactionManager extends ChangeNotifier {
  final StorageService _storage = StorageService();
  
  int _credits = 1000; // Starting amount
  int _gems = 50;
  List<Transaction> _history = [];
  
  // Getters
  int get credits => _credits;
  int get gems => _gems;
  List<Transaction> get history => _history;
  
  Future<void> initialize() async {
    _credits = await _storage.getInt('credits') ?? 1000;
    _gems = await _storage.getInt('gems') ?? 50;
    // Load transaction history from storage
    notifyListeners();
  }
  
  Future<bool> deductCredits(int amount, String reason) async {
    if (_credits >= amount) {
      _credits -= amount;
      await _storage.setInt('credits', _credits);
      
      _history.add(Transaction(
        amount: -amount,
        currency: 'credits',
        reason: reason,
        timestamp: DateTime.now(),
      ));
      
      notifyListeners();
      return true;
    }
    return false;
  }
  
  Future<void> addCredits(int amount, String reason) async {
    _credits += amount;
    await _storage.setInt('credits', _credits);
    
    _history.add(Transaction(
      amount: amount,
      currency: 'credits',
      reason: reason,
      timestamp: DateTime.now(),
    ));
    
    notifyListeners();
  }
  
  Future<bool> deductGems(int amount, String reason) async {
    if (_gems >= amount) {
      _gems -= amount;
      await _storage.setInt('gems', _gems);
      
      _history.add(Transaction(
        amount: -amount,
        currency: 'gems',
        reason: reason,
        timestamp: DateTime.now(),
      ));
      
      notifyListeners();
      return true;
    }
    return false;
  }
  
  Future<void> addGems(int amount, String reason) async {
    _gems += amount;
    await _storage.setInt('gems', _gems);
    
    _history.add(Transaction(
      amount: amount,
      currency: 'gems',
      reason: reason,
      timestamp: DateTime.now(),
    ));
    
    notifyListeners();
  }
  
  // Blackjack specific payouts
  Future<void> processBlackjackWin(Map<String, int> winnings) async {
    int totalWin = 0;
    
    winnings.forEach((betType, amount) {
      totalWin += amount;
    });
    
    if (totalWin > 0) {
      await addCredits(totalWin, 'Blackjack Win');
    }
  }
  
  Future<void> processBlackjackLoss(Map<String, int> losses) async {
    int totalLoss = 0;
    
    losses.forEach((betType, amount) {
      totalLoss += amount;
    });
    
    if (totalLoss > 0) {
      await deductCredits(totalLoss, 'Blackjack Loss');
    }
  }
  
  // Daily rewards
  Future<void> claimDailyReward(int day) async {
    int creditReward = day * 100;
    int gemReward = day >= 7 ? 10 : 0;
    
    await addCredits(creditReward, 'Daily Reward Day $day');
    if (gemReward > 0) {
      await addGems(gemReward, 'Daily Reward Bonus');
    }
    
    await _storage.setString('lastDailyReward', DateTime.now().toIso8601String());
  }
  
  Future<bool> canClaimDailyReward() async {
    String? lastClaim = await _storage.getString('lastDailyReward');
    if (lastClaim == null) return true;
    
    DateTime lastClaimDate = DateTime.parse(lastClaim);
    DateTime now = DateTime.now();
    
    return now.difference(lastClaimDate).inDays >= 1;
  }
  
  // Daily bonus (every 24 hours)
  Future<void> claimDailyBonus() async {
    try {
      await addCredits(200, 'Daily Bonus');
      await _storage.setString('lastDailyBonus', DateTime.now().toIso8601String());
    } catch (e) {
      // En cas d'erreur, on ne fait rien et on laisse l'utilisateur réessayer
      debugPrint('Erreur lors de la récupération du bonus quotidien: $e');
      // Re-lancer l'erreur pour que l'interface puisse la gérer
      rethrow;
    }
  }
  
  Future<bool> canClaimDailyBonus() async {
    try {
      String? lastClaim = await _storage.getString('lastDailyBonus');
      if (lastClaim == null) return true;
      
      DateTime lastClaimDate = DateTime.parse(lastClaim);
      DateTime now = DateTime.now();
      
      return now.difference(lastClaimDate).inHours >= 24;
    } catch (e) {
      // En cas d'erreur, on considère que le bonus peut être réclamé
      debugPrint('Erreur lors de la vérification du bonus quotidien: $e');
      return true;
    }
  }
  
  String getTimeUntilNextBonus() {
    try {
      String? lastClaim = _storage.getStringSync('lastDailyBonus');
      if (lastClaim == null) return 'now';
      
      DateTime lastClaimDate = DateTime.parse(lastClaim);
      DateTime nextBonus = lastClaimDate.add(const Duration(hours: 24));
      DateTime now = DateTime.now();
      
      if (now.isAfter(nextBonus)) return 'now';
      
      Duration remaining = nextBonus.difference(now);
      int hours = remaining.inHours;
      int minutes = remaining.inMinutes % 60;
      
      if (hours > 0) {
        return '${hours}h ${minutes}m';
      } else {
        return '${minutes}m';
      }
    } catch (e) {
      // En cas d'erreur, on considère que le bonus peut être réclamé maintenant
      debugPrint('Erreur lors du calcul du temps restant pour le bonus: $e');
      return 'now';
    }
  }
}

class Transaction {
  final int amount;
  final String currency;
  final String reason;
  final DateTime timestamp;
  
  Transaction({
    required this.amount,
    required this.currency,
    required this.reason,
    required this.timestamp,
  });
}