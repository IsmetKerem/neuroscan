/// API yapılandırması — sadece BURAYI değiştir!
///
/// Geliştirme (Wi-Fi, Mac IP):    http://192.168.1.34:8000
/// Sunum (ngrok URL):              https://xxxx-xxx.ngrok-free.app
/// Render deploy:                  https://yourapp.onrender.com
///
/// Android emülatör Mac'teki backend'e ulaşmak için:
///   - Eğer emülatör Mac'te → http://10.0.2.2:8000  (özel IP)
///   - Eğer gerçek cihaz aynı Wi-Fi'da → http://192.168.1.34:8000
class ApiConfig {
  // 🔴 BURAYI DEĞİŞTİR (sunum öncesi ngrok URL'ye çevir)
  static const String baseUrl = "https://neuroscan-backend-wr8x.onrender.com";

  static const String predictEndpoint = "$baseUrl/predict";
  static const String healthEndpoint = "$baseUrl/health";
}
