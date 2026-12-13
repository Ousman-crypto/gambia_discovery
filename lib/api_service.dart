import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Your live Render URL
  static const String baseUrl = 'https://bantaba-api-8shx.onrender.com';

  static Future<List<dynamic>> getBusinesses() async {
    final response = await http.get(Uri.parse('$baseUrl/businesses'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load businesses. Status: ${response.statusCode}');
    }
  }

  // THIS IS THE FUNCTION WE FORGOT TO ADD
  static String getOptimizedImage(String originalUrl, {int width = 800}) {
    if (originalUrl.isEmpty) return '';
    
    // Cloudinary URLs have '/upload/' in them. We inject our optimization right after it.
    if (originalUrl.contains('/upload/')) {
      return originalUrl.replaceFirst('/upload/', '/upload/f_auto,q_auto,w_$width/');
    }
    return originalUrl;
  }
}