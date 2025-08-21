import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageService {
  static const String _gamesPath = 'assets/images/games/';
  static const String _avatarsPath = 'assets/images/avatars/';

  // Images des jeux
  static const Map<String, String> gameImages = {
    'Blackjack': 'assets/images/real_games/blackjack.jpg',
    'Roulette': 'assets/images/real_games/roulette.jpg',
    'Baccarat': 'assets/images/real_games/baccarat.jpg',
    'Poker': 'assets/images/real_games/poker.jpg',
  };

  // Images des avatars
  static const Map<int, String> avatarImages = {
    0: '${_avatarsPath}avatar_1.svg',
    1: '${_avatarsPath}avatar_2.svg',
    2: '${_avatarsPath}avatar_3.svg',
    3: '${_avatarsPath}avatar_4.svg',
    4: '${_avatarsPath}avatar_5.svg',
    5: '${_avatarsPath}avatar_6.svg',
    6: '${_avatarsPath}avatar_7.svg',
    7: '${_avatarsPath}avatar_8.svg',
  };

  // Obtenir l'image d'un jeu
  static String getGameImage(String gameName) {
    return gameImages[gameName] ?? '${_gamesPath}blackjack.svg';
  }

  // Obtenir l'image d'un avatar
  static String getAvatarImage(int avatarIndex) {
    return avatarImages[avatarIndex] ?? '${_avatarsPath}avatar_1.svg';
  }

  // Widget pour afficher l'image d'un jeu
  static Widget buildGameImage(String gameName, {double? width, double? height}) {
    final imagePath = getGameImage(gameName);
    if (imagePath.endsWith('.svg')) {
      return SvgPicture.asset(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.contain,
      );
    } else {
      return Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }
  }

  // Widget pour afficher l'image d'un avatar
  static Widget buildAvatarImage(int avatarIndex, {double? width, double? height}) {
    final imagePath = getAvatarImage(avatarIndex);
    return SvgPicture.asset(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.contain,
    );
  }

  // Vérifier si une image existe
  static bool hasGameImage(String gameName) {
    return gameImages.containsKey(gameName);
  }

  static bool hasAvatarImage(int avatarIndex) {
    return avatarImages.containsKey(avatarIndex);
  }
}
