import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:urban_thread/core/supabase/supabase_service.dart';
import 'package:urban_thread/core/dependency_injection/service_locator.dart';
import 'package:urban_thread/core/utils/service_locator/service_locator.dart'
    as old_locator;
import 'package:urban_thread/urban_thread.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: '.env');

  // Initialize Supabase
  await SupabaseService.initialize();

  // Setup dependency injection (new Supabase-based services)
  await setupServiceLocator();

  // Setup old service locator (for backward compatibility with shop features)
  old_locator.setupOldServiceLocator();

  runApp(const UrbanThread());
}
