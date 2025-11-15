import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'firebase_options.dart';


Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Supabase.initialize(
      url: 'https://hppmhntcqizuoaimpepb.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhwcG1obnRjcWl6dW9haW1wZXBiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIwOTY0MzYsImV4cCI6MjA3NzY3MjQzNn0.Fk_SuiIF2qyOnCouGVm3-Onc5ysrHbPH_TRFmcGsuz4');
  runApp(const App());
}





