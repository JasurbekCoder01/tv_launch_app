import 'package:equatable/equatable.dart';

abstract class TvLauncherEvent extends Equatable {
  const TvLauncherEvent();

  @override
  List<Object?> get props => [];
}

// Ilovalarni yuklash
class LoadAppsEvent extends TvLauncherEvent {}

// HOME / LAUNCHER tanlash
class ToggleMenuEvent extends TvLauncherEvent {}

// Menu (HOME/LAUNCHER) va grid o‘rtasida navigatsiya
class SwitchFocusEvent extends TvLauncherEvent {
  final bool toMenu; // true => menyuga chiqish, false => gridga tushish
  const SwitchFocusEvent(this.toMenu);

  @override
  List<Object?> get props => [toMenu];
}

// Fokusni grid ichida harakatlantirish
class MoveFocusEvent extends TvLauncherEvent {
  final String direction; // 'up', 'down', 'left', 'right'
  const MoveFocusEvent(this.direction);

  @override
  List<Object?> get props => [direction];
}

// Tanlangan app’ni ochish
class OpenAppEvent extends TvLauncherEvent {}
