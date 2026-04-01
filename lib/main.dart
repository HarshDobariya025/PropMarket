import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'data/datasources/local_storage_service.dart';
import 'data/datasources/mock_property_datasource.dart';
import 'data/repositories/property_repository_impl.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/message_repository_impl.dart';
import 'domain/repositories/property_repository.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/message_repository.dart';
import 'presentation/bloc/auth/auth_cubit.dart';
import 'presentation/bloc/property/property_bloc.dart';
import 'presentation/bloc/favorites/favorites_cubit.dart';
import 'presentation/bloc/message/message_bloc.dart';
import 'presentation/bloc/bookings/bookings_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  final localStorage = LocalStorageService(prefs);

  // Initialize data sources
  final propertyDataSource = MockPropertyDataSource();

  // Initialize repositories
  final PropertyRepository propertyRepository = PropertyRepositoryImpl(propertyDataSource);
  final AuthRepository authRepository = AuthRepositoryImpl(localStorage);
  final MessageRepository messageRepository = MessageRepositoryImpl(localStorage);

  // Initialize Cubits/Blocs
  final authCubit = AuthCubit(authRepository);
  final propertyBloc = PropertyBloc(propertyRepository);
  final favoritesCubit = FavoritesCubit(localStorage);
  final messageBloc = MessageBloc(messageRepository);
  final bookingsCubit = BookingsCubit(localStorage);

  // Initialize Router
  final appRouter = AppRouter(
    authCubit: authCubit,
    propertyRepository: propertyRepository,
  );

  runApp(PropMarketApp(
    authCubit: authCubit,
    propertyBloc: propertyBloc,
    favoritesCubit: favoritesCubit,
    messageBloc: messageBloc,
    bookingsCubit: bookingsCubit,
    propertyRepository: propertyRepository,
    appRouter: appRouter,
  ));
}

class PropMarketApp extends StatelessWidget {
  final AuthCubit authCubit;
  final PropertyBloc propertyBloc;
  final FavoritesCubit favoritesCubit;
  final MessageBloc messageBloc;
  final BookingsCubit bookingsCubit;
  final PropertyRepository propertyRepository;
  final AppRouter appRouter;

  const PropMarketApp({
    super.key,
    required this.authCubit,
    required this.propertyBloc,
    required this.favoritesCubit,
    required this.messageBloc,
    required this.bookingsCubit,
    required this.propertyRepository,
    required this.appRouter,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PropertyRepository>.value(value: propertyRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>.value(value: authCubit),
          BlocProvider<PropertyBloc>.value(value: propertyBloc),
          BlocProvider<FavoritesCubit>.value(value: favoritesCubit),
          BlocProvider<MessageBloc>.value(value: messageBloc),
          BlocProvider<BookingsCubit>.value(value: bookingsCubit),
        ],
        child: MaterialApp.router(
          title: 'PropMarket',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          routerConfig: appRouter.router,
        ),
      ),
    );
  }
}
