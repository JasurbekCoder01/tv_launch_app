import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tv_app/src/bloc/tv_launcher_bloc.dart';
import 'package:tv_app/src/bloc/tv_launcher_event.dart';
import 'package:tv_app/src/bloc/tv_launcher_state.dart';
import 'package:tv_app/src/widget/item_widget.dart';
import 'package:tv_app/src/widget/menu_button.dart';

class TvLauncherScreen extends StatelessWidget {
  const TvLauncherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TvLauncherBloc()..add(LoadAppsEvent()),
      child: const _TvLauncherView(),
    );
  }
}

class _TvLauncherView extends StatelessWidget {
  const _TvLauncherView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvLauncherBloc, TvLauncherState>(
      builder: (context, state) {
        final bloc = context.read<TvLauncherBloc>();

        return RawKeyboardListener(
          autofocus: true,
          focusNode: FocusNode(),
          onKey: (event) {
            if (event is RawKeyDownEvent) {
              final key = event.logicalKey;
              if (state.inMenu) {
                if (key == LogicalKeyboardKey.arrowLeft ||
                    key == LogicalKeyboardKey.arrowRight) {
                  bloc.add(ToggleMenuEvent());
                } else if (key == LogicalKeyboardKey.arrowDown) {
                  bloc.add(const SwitchFocusEvent(false));
                } else if (key == LogicalKeyboardKey.enter ||
                    key == LogicalKeyboardKey.select) {
                  bloc.add(LoadAppsEvent());
                }
              } else {
                if (key == LogicalKeyboardKey.arrowUp &&
                    state.selectedIndex < bloc.crossAxisCount) {
                  bloc.add(const SwitchFocusEvent(true));
                } else if (key == LogicalKeyboardKey.arrowRight) {
                  bloc.add(const MoveFocusEvent('right'));
                } else if (key == LogicalKeyboardKey.arrowLeft) {
                  bloc.add(const MoveFocusEvent('left'));
                } else if (key == LogicalKeyboardKey.arrowDown) {
                  bloc.add(const MoveFocusEvent('down'));
                } else if (key == LogicalKeyboardKey.arrowUp) {
                  bloc.add(const MoveFocusEvent('up'));
                } else if (key == LogicalKeyboardKey.enter ||
                    key == LogicalKeyboardKey.select) {
                  bloc.add(OpenAppEvent());
                }
              }
            }
          },
          child: Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.grey.shade900,
              title: const Text(
                'TV Launcher',
                style: TextStyle(color: Colors.white),
              ),
            ),
            body: state.isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : Column(
                    children: [
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const SizedBox(width: 24),
                          MenuButton(
                            active: state.isHome,
                            text: "HOME",
                            inMenu: state.inMenu,
                          ),
                          const SizedBox(width: 24),
                          MenuButton(
                            active: !state.isHome,
                            text: "LAUNCHER",
                            inMenu: state.inMenu,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 16,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 5,
                                mainAxisSpacing: 30,
                                crossAxisSpacing: 30,
                                childAspectRatio: 0.9,
                              ),
                          itemCount: state.apps?.length ?? 0,
                          itemBuilder: (context, i) {
                            final app = state.apps![i];
                            final isSelected =
                                i == state.selectedIndex && !state.inMenu;
                            return ItemWidget(isSelected: isSelected, app: app);
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
