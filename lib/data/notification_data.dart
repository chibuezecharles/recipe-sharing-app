import 'package:recipe_app/utils/constants/app_colors.dart';
import 'package:recipe_app/models/notification_model.dart';

final List<NotificationModel> notifications = [
  NotificationModel(
    icon: '🍳',
    text: 'Your saved recipe is waiting for you — ready to cook today?',
    backgroundColor: AppColors.green,
    // size: 12,
  ),
  NotificationModel(
    icon: '🎉',
    text: 'Discover today\'s new recipe',
    backgroundColor: AppColors.white,
    isRead: true,
  ),
  NotificationModel(
    icon: '❤️',
    text: 'You liked Beef Stir-Fry — here\'s another dinner you\'ll love.',
    backgroundColor: AppColors.green,
  ),
  NotificationModel(
    icon: '🍰',
    text: 'New dessert recipe added! A sweet treat for weekend.',
    backgroundColor: AppColors.green,
  ),
  NotificationModel(
    icon: '👏',
    text: 'Shared a recipe? Try another one worth sharing!',
    backgroundColor: AppColors.green,
  ),
  NotificationModel(
    icon: '💡',
    text: 'Recipes similar to your favorites — ready to cook today?',
    backgroundColor: AppColors.green,
  ),
];
