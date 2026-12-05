import 'dart:convert';
import 'package:http/http.dart' as http;
import 'email_service.dart';

class BrevoEmailService implements EmailService {
  final String apiKey;
  final String senderEmail;
  final String senderName;
  final http.Client _client;

  BrevoEmailService({
    required this.apiKey,
    required this.senderEmail,
    required this.senderName,
    http.Client? client,
  }) : _client = client ?? http.Client();

  static final Uri _apiUri = Uri.parse(
    'https://api.brevo.com/v3/smtp/email',
  );

  @override
  Future<void> sendRegistrationCode({
    required String email,
    required String verificationCode,
  }) async {
    await _sendEmail(
      email: email,
      subject: 'Confirmation de votre email ',
      title: 'Confirmation de votre inscription ',
      message: 'Utilisez le code suivant pour confirmer votre adresse email: ',
      verificationCode: verificationCode,
    );
  }

  @override
  Future<void> sendPasswordResetCode({
    required String email,
    required String verificationCode,
  }) async {
    await _sendEmail(
      email: email,
      subject: 'Reinitialisation de votre mot de passe',
      title: 'Reinitialisation du mot de passe',
      message:
          'Utilisez le code suivant pour reinitialiser votre mot de passe: ',
      verificationCode: verificationCode,
    );
  }

  Future<void> _sendEmail({
    required String email,
    required String subject,
    required String title,
    required String message,
    required String verificationCode,
  })async { 
    final body = {
      'sender': {
        'name': senderName,
        'email': senderEmail,
      },
      
      'to': [
        {'email': email,},
      ],
      'subject': subject,
      'htmlContent': ''' 
        <html>
          <body>
            <h2>$title</h2>
            <p>$message</p>
            <h1>$verificationCode</h1>
            <p>Si vous n'etes pas a l'origine de cette demande ignorez cet email.</p>
          </body>
        </html>
      ''',
      'textContent': '$title\n\n$message\n\n$verificationCode',
    };

    final response = await _client
      .post(_apiUri, headers: {'accept': 'application/json', 'content-type': 'application/json', 'api-key': apiKey,}, body: jsonEncode(body),).timeout(const Duration(seconds: 15)); 
    
    if(response.statusCode < 200 || response.statusCode >= 300){
      throw Exception(
        'Echec de l\'envoi de l\'email.'
        'Code HTTP: ${response.statusCode}',
      );
    }
  }
  void dispose(){
    _client.close();
  }
}