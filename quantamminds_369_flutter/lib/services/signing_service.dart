import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../client.dart';

/// Holds each approver's Ed25519 key pair on this device only. Private key
/// bytes never leave the device — only the public key is registered with the
/// server.
class SigningService {
  static final _algorithm = Ed25519();
  static const _signPayloadPrefix = 'QuorumKey/approval/v1';

  /// Returns the registered signing-key id and public key (base64) for [userKey]
  /// (the auth user id string), generating and storing a key pair on first use.
  Future<({int keyId, String publicKey})> ensureKey(String userKey) async {
    final prefs = await SharedPreferences.getInstance();
    final pubB64 = prefs.getString('qk_pub_$userKey');
    final privB64 = prefs.getString('qk_priv_$userKey');

    String publicKey;
    if (pubB64 != null && privB64 != null) {
      publicKey = pubB64;
    } else {
      final keyPair = await _algorithm.newKeyPair();
      final public = await keyPair.extractPublicKey();
      final private = await keyPair.extractPrivateKeyBytes();
      publicKey = base64Encode(public.bytes);
      await prefs.setString('qk_pub_$userKey', publicKey);
      await prefs.setString('qk_priv_$userKey', base64Encode(private));
    }

    final keyId = await client.quorum.registerSigningKey(publicKey);
    return (keyId: keyId, publicKey: publicKey);
  }

  /// Signs the approval payload for [requestId] and returns the base64
  /// signature. The payload format must match the server's verifier exactly.
  Future<String> signApproval({
    required String userKey,
    required int requestId,
    required String requestHash,
  }) async {
    final keyPair = await _loadKeyPair(userKey);
    final payload =
        '$_signPayloadPrefix\nrequestId=$requestId\nrequestHash=$requestHash';
    final signature = await _algorithm.sign(
      utf8.encode(payload),
      keyPair: keyPair,
    );
    return base64Encode(signature.bytes);
  }

  Future<SimpleKeyPair> _loadKeyPair(String userKey) async {
    final prefs = await SharedPreferences.getInstance();
    final privB64 = prefs.getString('qk_priv_$userKey');
    final pubB64 = prefs.getString('qk_pub_$userKey');
    if (privB64 == null || pubB64 == null) {
      // First use goes through ensureKey so both halves exist.
      await ensureKey(userKey);
      return _loadKeyPair(userKey);
    }
    return SimpleKeyPairData(
      base64Decode(privB64),
      publicKey: SimplePublicKey(
        base64Decode(pubB64),
        type: KeyPairType.ed25519,
      ),
      type: KeyPairType.ed25519,
    );
  }
}

final signingService = SigningService();
