import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config.dart';

class PredictionResult {
  final String prediction;
  final Map<String, double> confidence;
  final String report;
  final String? sampleUsed;

  PredictionResult({
    required this.prediction,
    required this.confidence,
    required this.report,
    this.sampleUsed,
  });

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    final conf = (json['confidence'] as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, (v as num).toDouble()),
    );
    return PredictionResult(
      prediction: json['prediction'] as String,
      confidence: conf,
      report: json['report'] as String,
      sampleUsed: json['sample_used'] as String?,
    );
  }
}

class ApiService {
  static Future<PredictionResult> predict({
    required File eegImage,
    required double age,
    required int sex,
    required double moca,
    required double mmse,
    required double updrs,
    required double alpha,
    required double beta,
    required double theta,
    required double delta,
    required double gamma,
  }) async {
    final uri = Uri.parse(ApiConfig.predictEndpoint);
    final request = http.MultipartRequest('POST', uri);

    request.files.add(await http.MultipartFile.fromPath('eeg_image', eegImage.path));
    request.fields['age'] = age.toString();
    request.fields['sex'] = sex.toString();
    request.fields['moca'] = moca.toString();
    request.fields['mmse'] = mmse.toString();
    request.fields['updrs'] = updrs.toString();
    request.fields['alpha'] = alpha.toString();
    request.fields['beta'] = beta.toString();
    request.fields['theta'] = theta.toString();
    request.fields['delta'] = delta.toString();
    request.fields['gamma'] = gamma.toString();

    final streamed = await request.send().timeout(const Duration(seconds: 30));
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode != 200) {
      throw Exception('Backend hatası (${response.statusCode}): ${response.body}');
    }

    final data = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    return PredictionResult.fromJson(data);
  }
}
