import 'package:flutter/foundation.dart';
import '../../../core/network/lm_studio_client.dart';
import '../../../core/models/chat_message.dart';
import '../../../core/models/result.dart';
import '../../../config/your_config.dart';

class ChatProvider extends ChangeNotifier {
  LMStudioClient? _client;
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  bool _isConnected = false;
  String? _error;
  String? _selectedModel = MyDeviceConfig.DEFAULT_MODEL;
  List<String> _availableModels = [];

  // Getters used by UI
  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  bool get isConnected => _isConnected;
  String? get error => _error;
  String? get selectedModel => _selectedModel;
  List<String> get availableModels => List.unmodifiable(_availableModels);

  Future<void> initialize() async {
    try {
      _error = null;
      _client = await LMStudioClient.createForYourSetup();
      await testConnection();
      if (_isConnected) {
        await fetchModels();
        if (_availableModels.contains(MyDeviceConfig.DEFAULT_MODEL)) {
          _selectedModel = MyDeviceConfig.DEFAULT_MODEL;
        }
      }
    } catch (e) {
      _error = 'Failed to connect: $e';
      _isConnected = false;
      notifyListeners();
    }
  }

  Future<void> fetchModels() async {
    if (_client == null) return;
    final Result<List<String>, Exception> result = await _client!.getModels();
    result.fold((models) {
      _availableModels = models;
    }, (err) {
      _error = err.toString();
    });
    notifyListeners();
  }

  Future<void> testConnection() async {
    if (_client == null) return;
    final Result<bool, Exception> result = await _client!.testConnection();
    _isConnected = result.valueOrNull ?? false;
    _error = result.errorOrNull?.toString();
    notifyListeners();
  }

  Future<void> sendMessage(String content) async {
    if (_client == null || !_isConnected || _selectedModel == null) return;

    final userMessage = ChatMessage.user(content);
    _messages.add(userMessage);
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _client!.sendChatCompletion(
      model: _selectedModel!,
      messages: _messages,
      temperature: 0.7,
      maxTokens: 1000,
    );

    result.fold((response) {
      _messages.add(ChatMessage.assistant(response.content));
      _isLoading = false;
    }, (err) {
      _error = err.toString();
      _isLoading = false;
      _messages.removeLast();
    });
    notifyListeners();
  }

  Future<void> streamMessage(String content) async {
    if (_client == null || !_isConnected || _selectedModel == null) return;

    final userMessage = ChatMessage.user(content);
    _messages.add(userMessage);
    _isLoading = true;
    _error = null;
    notifyListeners();

    String assistantResponse = '';
    final assistantMessage = ChatMessage.assistant('');
    _messages.add(assistantMessage);

    await for (final chunk in _client!.streamChatCompletion(
      model: _selectedModel!,
      messages: _messages.sublist(0, _messages.length - 1),
      temperature: 0.7,
      maxTokens: 1000,
    )) {
      assistantResponse += chunk;
      _messages[_messages.length - 1] = ChatMessage.assistant(assistantResponse);
      notifyListeners();
    }

    _isLoading = false;
    notifyListeners();
  }

  void retryLastMessage() {
    if (_messages.length >= 2) {
      _messages.removeLast();
      final lastUserMessage = _messages.last.content;
      _messages.removeLast();
      sendMessage(lastUserMessage);
    }
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }

  void selectModel(String model) {
    _selectedModel = model;
    notifyListeners();
  }

  @override
  void dispose() {
    _client?.dispose();
    super.dispose();
  }
}