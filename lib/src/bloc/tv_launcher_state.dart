import 'package:equatable/equatable.dart';
import 'package:get_apps/models.dart';

class TvLauncherState extends Equatable {
  final List<AppInfo>? apps;
  final bool isHome;
  final bool inMenu;
  final int selectedIndex;
  final bool isLoading;

  const TvLauncherState({
    this.apps,
    this.isHome = true,
    this.inMenu = true,
    this.selectedIndex = 0,
    this.isLoading = false,
  });

  TvLauncherState copyWith({
    List<AppInfo>? apps,
    bool? isHome,
    bool? inMenu,
    int? selectedIndex,
    bool? isLoading,
  }) {
    return TvLauncherState(
      apps: apps ?? this.apps,
      isHome: isHome ?? this.isHome,
      inMenu: inMenu ?? this.inMenu,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [apps, isHome, inMenu, selectedIndex, isLoading];
}
