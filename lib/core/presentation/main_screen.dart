import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/cubit/auth_cubit.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/camera_widget.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/my_finds/cubit/my_finds_cubit.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/my_finds/views/my_finds_screen.dart';
// Stylists tab hidden for MVP
// import 'package:flutter_boilerplate/features/find_ai/presentation/stylist/views/stylists_screen.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/trending_finds/cubit/trending_finds_cubit.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/trending_finds/views/trending_screen.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';

enum DrawerItem {
  savedItems,
  blogs,
  myAccount,
  none,
}

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _innerRouterKey = GlobalKey<AutoRouterState>();
  final isDrawerOpen = ValueNotifier(false);
  StackRouter? router;
  final drawerItemNotifier = ValueNotifier(DrawerItem.none);
  List<DrawerItem> navigationStack = [];

  @override
  void initState() {
    super.initState();
    router = _innerRouterKey.currentState?.controller;
  }

  void addToNavigationStack(DrawerItem item) {
    navigationStack.add(item);
    Logger().i(navigationStack);
    setState(() {});
  }

  void removeFromNavigationStack() {
    if (navigationStack.isNotEmpty) {
      navigationStack.removeLast();
    }
    setState(() {});
    Logger().i(navigationStack);
  }

  static MainScreenState of(BuildContext context) {
    final result = context.findAncestorStateOfType<MainScreenState>();
    if (result != null) {
      return result;
    }
    throw FlutterError.fromParts(<DiagnosticsNode>[
      ErrorSummary(
        'MainScreenState.of() called with a context that does not contain a MainScreenState.',
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<MyFindsCubit>()..fetchMyFinds(),
        ),
        BlocProvider(
          create: (context) =>
              getIt<TrendingFindsCubit>()..fetchTrendingFinds(),
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: buildAppBar(),
        body: Scaffold(
          key: _scaffoldKey,
          floatingActionButton: buildFAB(context),
          endDrawer: buildEndDrawer(context),
          onEndDrawerChanged: (isOpened) => isDrawerOpen.value = isOpened,
          body: AutoRouter(
            key: _innerRouterKey,
          ),
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      title: ValueListenableBuilder(
        valueListenable: drawerItemNotifier,
        builder: (context, drawerItem, _) {
          if (drawerItem == DrawerItem.savedItems) {
            return Row(
              children: [
                BackButton(
                  onPressed: () {
                    drawerItemNotifier.value = navigationStack.length > 1
                        ? navigationStack[navigationStack.length - 2]
                        : DrawerItem.none;
                    _innerRouterKey.currentState?.controller?.maybePop();
                    removeFromNavigationStack();
                  },
                ),
                8.horizontalSpace,
                const AppText(
                  text: 'Saved',
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ],
            );
          } else if (drawerItem == DrawerItem.blogs) {
            return Row(
              children: [
                BackButton(
                  onPressed: () {
                    drawerItemNotifier.value = navigationStack.length > 1
                        ? navigationStack[navigationStack.length - 2]
                        : DrawerItem.none;
                    _innerRouterKey.currentState?.controller?.maybePop();
                    removeFromNavigationStack();
                  },
                ),
                8.horizontalSpace,
                const AppText(
                  text: 'Blogs',
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ],
            );
          } else if (drawerItem == DrawerItem.myAccount) {
            return Row(
              children: [
                BackButton(
                  onPressed: () {
                    drawerItemNotifier.value = navigationStack.length > 1
                        ? navigationStack[navigationStack.length - 2]
                        : DrawerItem.none;
                    _innerRouterKey.currentState?.controller?.maybePop();
                    removeFromNavigationStack();
                  },
                ),
                8.horizontalSpace,
                const AppText(
                  text: 'My Account',
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ],
            );
          }
          return SizedBox(
            width: 116.w,
            child: Assets.images.svg.findsLogo.svg(),
          );
        },
      ),
      actionsPadding: EdgeInsets.zero,
      actions: [
        IconButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                  builder: (context) => const CameraWidget(),),
            );
          },
          icon: Assets.images.svg.search.svg(),
        ),
        ValueListenableBuilder(
          valueListenable: isDrawerOpen,
          builder: (context, open, _) {
            return IconButton(
              onPressed: () {
                if (_scaffoldKey.currentState!.isEndDrawerOpen) {
                  _scaffoldKey.currentState!.closeEndDrawer();
                } else {
                  _scaffoldKey.currentState!.openEndDrawer();
                }
              },
              icon:
                  open ? const Icon(Icons.close) : Assets.images.svg.menu.svg(),
            );
          },
        ),
      ],
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(
          height: 1,
          thickness: 1,
          color: AppColors.black,
        ),
      ),
    );
  }

  FloatingActionButton buildFAB(BuildContext context) {
    return FloatingActionButton(
      heroTag: null,
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const CameraWidget()),
        );
      },
      backgroundColor: AppColors.blackShade1,
      child: Assets.images.svg.searchVisual.svg(),
    );
  }

  Drawer buildEndDrawer(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(),
      width: 212.w,
      backgroundColor: AppColors.white,
      child: Column(
        children: [
          ListTile(
            title: const AppText(
              text: 'Saved items',
              size: 14,
              fontWeight: FontWeight.w600,
            ),
            onTap: () {
              if (_scaffoldKey.currentState!.isEndDrawerOpen) {
                _scaffoldKey.currentState!.closeEndDrawer();
                isDrawerOpen.value = false;
              }
              if (drawerItemNotifier.value == DrawerItem.savedItems) {
                return;
              }
              context.router.push(const SavedFindsRoute());
              drawerItemNotifier.value = DrawerItem.savedItems;
              addToNavigationStack(DrawerItem.savedItems);
            },
            trailing: const Icon(Icons.keyboard_arrow_right_outlined),
          ),
          ListTile(
            title: const AppText(
              text: 'Blogs',
              size: 14,
              fontWeight: FontWeight.w600,
            ),
            onTap: () {
              if (_scaffoldKey.currentState!.isEndDrawerOpen) {
                _scaffoldKey.currentState!.closeEndDrawer();
                isDrawerOpen.value = false;
              }
              if (drawerItemNotifier.value == DrawerItem.blogs) {
                return;
              }
              context.router.push(const BlogsRoute());
              addToNavigationStack(DrawerItem.blogs);
              drawerItemNotifier.value = DrawerItem.blogs;
            },
            trailing: const Icon(Icons.keyboard_arrow_right_outlined),
          ),
          ListTile(
            title: const AppText(
              text: 'My account',
              size: 14,
              fontWeight: FontWeight.w600,
            ),
            onTap: () {
              if (_scaffoldKey.currentState!.isEndDrawerOpen) {
                _scaffoldKey.currentState!.closeEndDrawer();
                isDrawerOpen.value = false;
              }
              if (drawerItemNotifier.value == DrawerItem.myAccount) {
                return;
              }

              context.router.push(const MyAccountRoute());
              addToNavigationStack(DrawerItem.myAccount);
              drawerItemNotifier.value = DrawerItem.myAccount;
            },
            trailing: const Icon(Icons.keyboard_arrow_right_outlined),
          ),
          const Spacer(),
          ListTile(
            onTap: () {
              context.read<AuthCubit>().onLogout();
            },
            title: const AppText(
              text: 'Sign out',
              size: 14,
              fontWeight: FontWeight.w600,
            ),
            leading: const Icon(Icons.logout),
          ),
          24.verticalSpace,
        ],
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    required this.title,
    required this.subtitle,
    this.showAddButtton = true,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool showAddButtton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16).dg,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // image
            Assets.images.png.findsLogo.image(
              width: 150.w,
              height: 50.h,
              colorBlendMode: BlendMode.srcIn,
              color: Colors.grey.shade700,
            ),

            AppText(
              text: title,
              textAlign: TextAlign.center,
              size: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.grey4,
            ),
            AppText(
              text: subtitle,
              textAlign: TextAlign.center,
              size: 14,
              color: AppColors.grey4,
            ),
            24.verticalSpace,
            if (showAddButtton)
              FloatingActionButton.extended(
                heroTag: null,
                onPressed: () {
                  context.router.root.pushWidget(const CameraWidget());
                },
                backgroundColor: AppColors.blackShade1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32).r,
                ),
                icon: Assets.images.svg.searchVisual.svg(),
                label: const AppText(
                  text: 'Add photo',
                  size: 14,
                  color: AppColors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

@RoutePage(name: 'MainBodyRoute')
class MainBody extends StatelessWidget {
  const MainBody({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          PreferredSize(
            preferredSize: const Size.fromHeight(34 + 1),
            child: Column(
              children: [
                TabBar(
                  tabs: const [
                    Tab(
                      text: 'My Finds',
                      height: 34,
                    ),
                    Tab(
                      text: 'Trending',
                      height: 34,
                    ),
                    // Stylists tab hidden for MVP
                    // Tab(
                    //   text: 'Stylists',
                    //   height: 34,
                    // ),
                  ],
                  indicatorColor: Colors.black,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: GoogleFonts.bioRhyme(
                    fontSize: 12.sp,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  unselectedLabelStyle: GoogleFonts.bioRhyme(
                    fontSize: 12.sp,
                    color: AppColors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                MyFindsScreen(),
                TrendingScreen(),
                // StylistsScreen(), // Hidden for MVP
              ],
            ),
          ),
        ],
      ),
    );
  }
}
