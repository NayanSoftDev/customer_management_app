import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'core/network/api_service.dart';
import 'features/auth/data/datasourses/auth_local_data_source.dart';
import 'features/auth/data/datasourses/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/auth/presentation/widgets/login_screen.dart';
import 'features/customers/data/datasources/customer_remote_data_source.dart';
import 'features/customers/data/repositories/customer_repository_impl.dart';
import 'features/customers/domain/repositories/customer_repository.dart';
import 'features/customers/presentation/providers/customer_provider.dart';
import 'features/customers/presentation/widgets/customer_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final httpClient = http.Client();

  runApp(MyApp(
    sharedPreferences: sharedPreferences,
    httpClient: httpClient,
  ));
}

class MyApp extends StatelessWidget {
  final SharedPreferences sharedPreferences;
  final http.Client httpClient;

  const MyApp({
    Key? key,
    required this.sharedPreferences,
    required this.httpClient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Core Providers
        Provider<ApiService>(
          create: (_) => ApiService(client: httpClient),
        ),

        // Auth Providers
        Provider<AuthLocalDataSource>(
          create: (_) => AuthLocalDataSourceImpl(sharedPreferences: sharedPreferences),
        ),
        Provider<AuthRemoteDataSource>(
          create: (context) => AuthRemoteDataSourceImpl(
            apiService: context.read<ApiService>(),
          ),
        ),
        Provider<AuthRepository>(
          create: (context) => AuthRepositoryImpl(
            remoteDataSource: context.read<AuthRemoteDataSource>(),
            localDataSource: context.read<AuthLocalDataSource>(),
          ),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(
            authRepository: context.read<AuthRepository>(),
          )..checkLoginStatus(),
        ),

        // Customer Providers
        Provider<CustomerRemoteDataSource>(
          create: (context) => CustomerRemoteDataSourceImpl(
            apiService: context.read<ApiService>(),
          ),
        ),
        Provider<CustomerRepository>(
          create: (context) => CustomerRepositoryImpl(
            remoteDataSource: context.read<CustomerRemoteDataSource>(),
          ),
        ),
        ChangeNotifierProvider<CustomerProvider>(
          create: (context) => CustomerProvider(
            customerRepository: context.read<CustomerRepository>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Customer Management',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          fontFamily: 'Inter',
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const AuthWrapper(),
          '/login': (context) => const LoginScreen(),
          '/customers': (context) => const CustomerListScreen(),
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (authProvider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return authProvider.isLoggedIn
            ? const CustomerListScreen()
            : const LoginScreen();
      },
    );
  }
}