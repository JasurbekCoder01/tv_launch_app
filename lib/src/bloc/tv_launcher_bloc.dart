import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_apps/get_apps.dart';
import 'package:get_apps/models.dart';
import 'tv_launcher_event.dart';
import 'tv_launcher_state.dart';

class TvLauncherBloc extends Bloc<TvLauncherEvent, TvLauncherState> {
  final int crossAxisCount = 5;

  TvLauncherBloc() : super(const TvLauncherState()) {
    on<LoadAppsEvent>(_onLoadApps);
    on<ToggleMenuEvent>(_onToggleMenu);
    on<SwitchFocusEvent>(_onSwitchFocus);
    on<MoveFocusEvent>(_onMoveFocus);
    on<OpenAppEvent>(_onOpenApp);
  }

  Future<void> _onLoadApps(
      LoadAppsEvent event, Emitter<TvLauncherState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final apps = await GetApps().getApps(
        appType: state.isHome ? AppType.system : AppType.user,
      );
      emit(state.copyWith(apps: apps, isLoading: false));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _onToggleMenu(ToggleMenuEvent event, Emitter<TvLauncherState> emit) {
    emit(state.copyWith(isHome: !state.isHome));
  }

  void _onSwitchFocus(SwitchFocusEvent event, Emitter<TvLauncherState> emit) {
    emit(state.copyWith(inMenu: event.toMenu));
  }

  void _onMoveFocus(MoveFocusEvent event, Emitter<TvLauncherState> emit) {
    int index = state.selectedIndex;
    final apps = state.apps ?? [];
    final maxIndex = apps.length - 1;

    switch (event.direction) {
      case 'right':
        if (index < maxIndex) index++;
        break;
      case 'left':
        if (index > 0) index--;
        break;
      case 'down':
        final next = index + crossAxisCount;
        if (next <= maxIndex) index = next;
        break;
      case 'up':
        final prev = index - crossAxisCount;
        if (prev >= 0) index = prev;
        break;
    }

    emit(state.copyWith(selectedIndex: index));
  }

  Future<void> _onOpenApp(
      OpenAppEvent event, Emitter<TvLauncherState> emit) async {
    if (state.apps != null && state.apps!.isNotEmpty) {
      final app = state.apps![state.selectedIndex];
      await GetApps().openApp(app.appPackage);
    }
  }
}
