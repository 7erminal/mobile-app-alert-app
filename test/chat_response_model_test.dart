import 'package:flutter_test/flutter_test.dart';
import 'package:mobileapp_alert_app/infrastructure/model/chat_response_model.dart';

void main() {
  test('parses wrapped backend response with string metadata', () {
    final raw = {
      'StatusDesc': 'Success',
      'Result': {
        'ai_response': {
          'model': 'ecobankSupportModel',
          'created_at': '2026-08-06T09:38:32.532396Z',
          'message': {
            'role': 'assistant',
            'content': 'You\'re looking for AWA cluster details.',
          },
          'done': true,
          'total_duration': 4539230209.0,
        },
        'metadata': {
          'query_analysis':
              "{'intent': 'reference', 'entities': []}",
          'retrieval_info':
              "{'chunks_used': 1, 'sources': [{'section': 'Country Clusters', 'type': 'country_clusters', 'similarity': 0}]}",
          'session_info':
              "{'session_id': 'af42515b-c180-4482-a1e7-c9f846e7f44e', 'session_id_generated': True, 'user_id': 'mobile-1786008619721', 'message_count': 6}",
        },
      },
      'StatusCode': 200,
    };

    final model = ChatResponseModel.fromJson(
      Map<String, dynamic>.from(raw),
    );

    expect(model.content, 'You\'re looking for AWA cluster details.');
    expect(model.sessionId, 'af42515b-c180-4482-a1e7-c9f846e7f44e');
    expect(model.intent, 'reference');
    expect(model.messageCount, 6);
    expect(model.done, isTrue);
  });

  test('parses raw response without wrapper', () {
    final raw = {
      'ai_response': {
        'message': {'role': 'assistant', 'content': 'hello'},
        'done': false,
      },
      'metadata': {},
    };

    final model = ChatResponseModel.fromJson(
      Map<String, dynamic>.from(raw),
    );

    expect(model.content, 'hello');
    expect(model.done, isFalse);
  });
}
