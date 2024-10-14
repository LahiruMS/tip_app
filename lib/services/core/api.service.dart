import 'package:enhanced_http/enhanced_http.dart';
import 'package:tipapp/config/secrets.dart';

EnhancedHttp http = EnhancedHttp(baseURL: Secrets.serverUrl!);
