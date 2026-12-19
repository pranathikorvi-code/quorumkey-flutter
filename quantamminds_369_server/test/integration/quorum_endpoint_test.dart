import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:quantamminds_369_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  // withServerpod boots the server without run(), so auth services are not
  // initialized. deleteMyAccount needs AuthServices.instance.authUsers.
  AuthServices.set(
    tokenManagerBuilders: [
      ServerSideSessionsConfig(sessionKeyHashPepper: 'test-pepper'),
    ],
  );

  withServerpod('Given Quorum endpoints', (sessionBuilder, endpoints) {
    // Fixed auth user ids so seeded AppUser rows match the test sessions.
    final userIds = {
      'admin': '11111111-1111-4111-8111-111111111111',
      'approverA': '22222222-2222-4222-8222-222222222222',
      'approverB': '33333333-3333-4333-8333-333333333333',
      'approverC': '44444444-4444-4444-8444-444444444444',
      'lateApprover': '55555555-5555-4555-8555-555555555555',
      'auditor': '66666666-6666-4666-8666-666666666666',
    };

    // userIdentifier must be the auth user's UUID — the endpoint resolves it
    // through AuthenticationInfoAuthUserId.authUserId.
    TestSessionBuilder asUser(String key) => sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userIds[key]!,
        {Scope('user')},
        authId: userIds[key]!,
      ),
    );

    final signedOut = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.unauthenticated(),
    );

    final session = sessionBuilder.build();

    Future<AppUser> addUser(
      String key,
      String name,
      UserRole role, {
      UuidValue? authUserId,
    }) {
      return AppUser.db.insertRow(
        session,
        AppUser(
          authUserId: authUserId ?? UuidValue.fromString(userIds[key]!),
          email: '$key@quorumkey.test',
          displayName: name,
          role: role,
        ),
      );
    }

    group('when signed out', () {
      test('then every endpoint refuses the call', () async {
        await expectLater(
          endpoints.quorum.getMe(signedOut),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.createRequest(
            signedOut,
            title: 't',
            description: 'd',
            changesSummary: 'Rotate edge cipher suites',
            productName: 'CoreLedger',
            bankGroup: BankGroup.coreBanking,
            targetEnvironment: 'production',
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.listActiveRequests(signedOut),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.joinRoom(signedOut, 'ABC123'),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.getRoom(signedOut, 1),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.registerSigningKey(signedOut, 'AAAA'),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.signRequest(
            signedOut,
            requestId: 1,
            keyId: 1,
            signature: 'AAAA',
            accessCode: 'XXXXXX',
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.submitMotion(
            signedOut,
            requestId: 1,
            nonce: 'X',
            demoFallback: true,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.rejectRequest(signedOut, 1),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.archiveRequest(signedOut, 1),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.getEvidenceUploadDescription(
            signedOut,
            1,
            'a.pdf',
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.confirmEvidenceUpload(
            signedOut,
            1,
            'requests/1/evidence-x.pdf',
            'x.pdf',
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.getEvidenceDownload(signedOut, 1),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.listAudit(signedOut),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.verifyAuditChain(signedOut),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.runSecurityProbe(
            signedOut,
            kind: SecurityProbeKind.expiredCode,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.deleteMyAccount(signedOut),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.listUserDirectory(signedOut),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.quorum.setUserArchived(
            signedOut,
            'x@quorumkey.test',
            archived: true,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });
    });

    group('when users have roles', () {
      late CreatedRequest created;

      setUp(() async {
        await addUser('admin', 'Alex Admin', UserRole.admin);
        await addUser('approverA', 'Mara Voss', UserRole.approver);
        await addUser('approverB', 'Dev Okafor', UserRole.approver);
        await addUser('approverC', 'Sana Lindqvist', UserRole.approver);
        await addUser('auditor', 'Otto Auditor', UserRole.auditor);
        created = await endpoints.quorum.createRequest(
          asUser('admin'),
          title: 'Production Configuration Change',
          description: 'Rotate edge TLS certificates',
          changesSummary: 'Rotate edge cipher suites',
          productName: 'CoreLedger',
          bankGroup: BankGroup.coreBanking,
          targetEnvironment: 'production',
        );
      });

      test(
        'then admin creates a request and all approvers get seats',
        () async {
          final room = await endpoints.quorum.getRoom(
            asUser('approverA'),
            created.requestId,
          );
          expect(room.quorumRequired, 3);
          expect(room.signedCount, 0);
          expect(room.canSign, isTrue);
          expect(room.approvers, hasLength(3));
        },
      );

      test(
        'then banking fields round-trip to room and request list',
        () async {
          final room = await endpoints.quorum.getRoom(
            asUser('approverA'),
            created.requestId,
          );
          expect(room.title, 'Production Configuration Change');
          expect(room.description, 'Rotate edge TLS certificates');
          expect(room.changesSummary, 'Rotate edge cipher suites');
          expect(room.productName, 'CoreLedger');
          expect(room.bankGroup, BankGroup.coreBanking);
          expect(room.targetEnvironment, 'production');

          final active = await endpoints.quorum.listActiveRequests(
            asUser('admin'),
          );
          final summary = active.singleWhere(
            (r) => r.requestId == created.requestId,
          );
          expect(summary.productName, 'CoreLedger');
          expect(summary.bankGroup, BankGroup.coreBanking);
        },
      );

      test('then auditor cannot create a request', () async {
        await expectLater(
          endpoints.quorum.createRequest(
            asUser('auditor'),
            title: 't',
            description: 'd',
            changesSummary: 'Rotate edge cipher suites',
            productName: 'CoreLedger',
            bankGroup: BankGroup.coreBanking,
            targetEnvironment: 'production',
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test('then auditor cannot enter rooms or list requests', () async {
        await expectLater(
          endpoints.quorum.joinRoom(asUser('auditor'), 'ANYCODE'),
          throwsA(isA<QuorumException>()),
        );
        await expectLater(
          endpoints.quorum.getRoom(asUser('auditor'), created.requestId),
          throwsA(isA<QuorumException>()),
        );
        await expectLater(
          endpoints.quorum.listActiveRequests(asUser('auditor')),
          throwsA(isA<QuorumException>()),
        );
      });

      test('then approver cannot read the audit log', () async {
        await expectLater(
          endpoints.quorum.listAudit(asUser('approverA')),
          throwsA(isA<QuorumException>()),
        );
      });

      test(
        'then security probes are admin/auditor only and fail closed',
        () async {
          await expectLater(
            endpoints.quorum.runSecurityProbe(
              asUser('approverA'),
              kind: SecurityProbeKind.expiredCode,
            ),
            throwsA(isA<QuorumException>()),
          );
          await expectLater(
            endpoints.quorum.runSecurityProbe(
              asUser('approverA'),
              kind: SecurityProbeKind.roleBlock,
            ),
            throwsA(isA<QuorumException>()),
          );

          final expired = await endpoints.quorum.runSecurityProbe(
            asUser('admin'),
            kind: SecurityProbeKind.expiredCode,
            requestId: created.requestId,
          );
          expect(expired.blocked, isTrue);
          expect(expired.headline, contains('rejected'));

          final role = await endpoints.quorum.runSecurityProbe(
            asUser('admin'),
            kind: SecurityProbeKind.roleBlock,
          );
          expect(role.blocked, isTrue);

          final auditorRole = await endpoints.quorum.runSecurityProbe(
            asUser('auditor'),
            kind: SecurityProbeKind.roleBlock,
          );
          expect(auditorRole.blocked, isTrue);
        },
      );

      test('then admin and auditor can read the audit log', () async {
        // setUp created one request, which wrote a request_created entry.
        for (final key in ['admin', 'auditor']) {
          final entries = await endpoints.quorum.listAudit(asUser(key));
          expect(entries, hasLength(1));
          expect(entries.single.action, 'request_created');
          expect(entries.single.requestId, created.requestId);
        }
      });

      test('then approver cannot create a request', () async {
        await expectLater(
          endpoints.quorum.createRequest(
            asUser('approverA'),
            title: 't',
            description: 'd',
            changesSummary: 'Rotate edge cipher suites',
            productName: 'CoreLedger',
            bankGroup: BankGroup.coreBanking,
            targetEnvironment: 'production',
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test('then auditor cannot sign or submit the motion signal', () async {
        await expectLater(
          endpoints.quorum.signRequest(
            asUser('auditor'),
            requestId: created.requestId,
            keyId: 1,
            signature: 'AAAA',
            accessCode: 'XXXXXX',
          ),
          throwsA(isA<QuorumException>()),
        );
        await expectLater(
          endpoints.quorum.submitMotion(
            asUser('auditor'),
            requestId: created.requestId,
            nonce: 'X',
            demoFallback: true,
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test('then getMe returns only the caller\'s own profile', () async {
        final me = await endpoints.quorum.getMe(asUser('approverB'));
        expect(me?.displayName, 'Dev Okafor');
        expect(me?.role.name, UserRole.approver.name);
        expect(me?.email, 'approverB@quorumkey.test');
      });

      test(
        'then one approver\'s keys and seat are untouched by another',
        () async {
          final algorithm = Ed25519();
          final keyPair = await algorithm.newKeyPair();
          final publicKey = await keyPair.extractPublicKey();
          await endpoints.quorum.registerSigningKey(
            asUser('approverA'),
            base64Encode(publicKey.bytes),
          );

          final approverBId = UuidValue.fromString(userIds['approverB']!);
          expect(
            await SigningKey.db.find(
              session,
              where: (t) => t.authUserId.equals(approverBId),
            ),
            isEmpty,
          );
          final seatB = await RequestApprover.db.findFirstRow(
            session,
            where: (t) =>
                t.requestId.equals(created.requestId) &
                t.authUserId.equals(approverBId),
          );
          expect(seatB, isNotNull);
          expect(seatB!.signature, isNull);
          expect(seatB.motionConfirmedAt, isNull);
        },
      );

      test('then only admin can request an evidence upload ticket', () async {
        await expectLater(
          endpoints.quorum.getEvidenceUploadDescription(
            asUser('approverA'),
            created.requestId,
            'evidence.pdf',
          ),
          throwsA(isA<QuorumException>()),
        );
        await expectLater(
          endpoints.quorum.confirmEvidenceUpload(
            asUser('auditor'),
            created.requestId,
            'requests/${created.requestId}/evidence-x.pdf',
            'x.pdf',
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test('then disallowed evidence file types are refused', () async {
        await expectLater(
          endpoints.quorum.getEvidenceUploadDescription(
            asUser('admin'),
            created.requestId,
            'payload.exe',
          ),
          throwsA(isA<QuorumException>()),
        );
        await expectLater(
          endpoints.quorum.getEvidenceUploadDescription(
            asUser('admin'),
            created.requestId,
            'noextension',
          ),
          throwsA(isA<QuorumException>()),
        );

        final ticket = await endpoints.quorum.getEvidenceUploadDescription(
          asUser('admin'),
          created.requestId,
          'change-ticket.pdf',
        );
        expect(ticket.path, startsWith('requests/${created.requestId}/'));
        expect(ticket.uploadDescription, isNotEmpty);
      });

      test(
        'then a valid evidence upload is hashed, recorded, and downloadable',
        () async {
          final bytes = utf8.encode('{"change":"rotate-cipher"}');
          final ticket = await endpoints.quorum.getEvidenceUploadDescription(
            asUser('admin'),
            created.requestId,
            'change-evidence.json',
            fileSizeBytes: bytes.length,
          );
          await session.storage.storeFile(
            storageId: 'private',
            path: ticket.path,
            byteData: ByteData.view(
              Uint8List.fromList(bytes).buffer,
            ),
          );

          await endpoints.quorum.confirmEvidenceUpload(
            asUser('admin'),
            created.requestId,
            ticket.path,
            'change-evidence.json',
          );

          // An EvidenceFile row records name, type, size, path, and hash.
          final files = await EvidenceFile.db.find(
            session,
            where: (t) => t.requestId.equals(created.requestId),
          );
          expect(files, hasLength(1));
          final file = files.single;
          expect(file.fileName, 'change-evidence.json');
          expect(file.mimeType, 'application/json');
          expect(file.sizeBytes, bytes.length);
          expect(file.storagePath, ticket.path);
          expect(
            file.sha256Hash,
            crypto.sha256.convert(Uint8List.fromList(bytes)).toString(),
          );

          // The room exposes the evidence name and a participant can
          // download it; a non-participant still cannot.
          final room = await endpoints.quorum.getRoom(
            asUser('approverA'),
            created.requestId,
          );
          expect(room.evidenceName, 'change-evidence.json');
          final url = await endpoints.quorum.getEvidenceDownload(
            asUser('approverA'),
            created.requestId,
          );
          expect(url, isNotEmpty);
        },
      );

      test(
        'then oversized evidence is refused at ticket and confirm',
        () async {
          await expectLater(
            endpoints.quorum.getEvidenceUploadDescription(
              asUser('admin'),
              created.requestId,
              'big.pdf',
              fileSizeBytes: 11 * 1024 * 1024,
            ),
            throwsA(isA<QuorumException>()),
          );

          // A file over the limit that reached storage anyway is deleted and
          // refused at confirm time.
          final path = 'requests/${created.requestId}/evidence-big.pdf';
          final big = Uint8List(10 * 1024 * 1024 + 1);
          await session.storage.storeFile(
            storageId: 'private',
            path: path,
            byteData: ByteData.view(big.buffer),
          );
          await expectLater(
            endpoints.quorum.confirmEvidenceUpload(
              asUser('admin'),
              created.requestId,
              path,
              'big.pdf',
            ),
            throwsA(isA<QuorumException>()),
          );
          expect(
            await session.storage.fileExists(storageId: 'private', path: path),
            isFalse,
          );
        },
      );

      test(
        'then confirming an upload that never happened is refused',
        () async {
          await expectLater(
            endpoints.quorum.confirmEvidenceUpload(
              asUser('admin'),
              created.requestId,
              'requests/${created.requestId}/evidence-abc12345.pdf',
              'evidence.pdf',
            ),
            throwsA(isA<QuorumException>()),
          );
          // A path outside this request's folder is refused outright.
          await expectLater(
            endpoints.quorum.confirmEvidenceUpload(
              asUser('admin'),
              created.requestId,
              'requests/999999/evidence-x.pdf',
              'x.pdf',
            ),
            throwsA(isA<QuorumException>()),
          );
        },
      );

      test(
        'then evidence downloads are limited to request participants',
        () async {
          // No evidence attached yet — refused for everyone.
          await expectLater(
            endpoints.quorum.getEvidenceDownload(
              asUser('admin'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );

          // Plant the file and point the request at it.
          final evidencePath =
              'requests/${created.requestId}/evidence-test.pdf';
          final bytes = Uint8List.fromList(utf8.encode('pdf-bytes'));
          await session.storage.storeFile(
            storageId: 'private',
            path: evidencePath,
            byteData: ByteData.view(
              bytes.buffer,
              bytes.offsetInBytes,
              bytes.length,
            ),
          );
          final requestRow = await ApprovalRequest.db.findById(
            session,
            created.requestId,
          );
          await ApprovalRequest.db.updateRow(
            session,
            requestRow!
              ..evidencePath = evidencePath
              ..evidenceName = 'ticket.pdf',
          );

          // An approver with no seat on this request is refused.
          await addUser('lateApprover', 'Late Approver', UserRole.approver);
          await expectLater(
            endpoints.quorum.getEvidenceDownload(
              asUser('lateApprover'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );

          // Auditors read the audit log only — evidence is refused.
          await expectLater(
            endpoints.quorum.getEvidenceDownload(
              asUser('auditor'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );

          // Seated approver and admin can get a URL.
          for (final key in ['approverA', 'admin']) {
            final url = await endpoints.quorum.getEvidenceDownload(
              asUser(key),
              created.requestId,
            );
            expect(url, isNotEmpty);
          }
        },
      );

      test('then admin cannot sign a request', () async {
        await expectLater(
          endpoints.quorum.signRequest(
            asUser('admin'),
            requestId: created.requestId,
            keyId: 1,
            signature: 'AAAA',
            accessCode: 'XXXXXX',
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test('then admin cannot submit the motion signal', () async {
        await expectLater(
          endpoints.quorum.submitMotion(
            asUser('admin'),
            requestId: created.requestId,
            nonce: 'X',
            demoFallback: true,
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test(
        'then approver without a seat cannot sign or reject the request',
        () async {
          // This approver joins after the request was created, so no seat.
          await addUser('lateApprover', 'Late Approver', UserRole.approver);
          final room = await endpoints.quorum.getRoom(
            asUser('admin'),
            created.requestId,
          );
          await expectLater(
            endpoints.quorum.signRequest(
              asUser('lateApprover'),
              requestId: created.requestId,
              keyId: 1,
              signature: 'AAAA',
              accessCode: room.accessCode!,
            ),
            throwsA(isA<QuorumException>()),
          );
          await expectLater(
            endpoints.quorum.rejectRequest(
              asUser('lateApprover'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );
        },
      );

      test(
        'then an approver cannot use another user\'s signing key',
        () async {
          final algorithm = Ed25519();
          final keyPairA = await algorithm.newKeyPair();
          final publicA = await keyPairA.extractPublicKey();
          final keyIdA = await endpoints.quorum.registerSigningKey(
            asUser('approverA'),
            base64Encode(publicA.bytes),
          );
          final room = await endpoints.quorum.getRoom(
            asUser('admin'),
            created.requestId,
          );

          await expectLater(
            endpoints.quorum.signRequest(
              asUser('approverB'),
              requestId: created.requestId,
              keyId: keyIdA,
              signature: 'AAAA',
              accessCode: room.accessCode!,
            ),
            throwsA(isA<QuorumException>()),
          );
        },
      );

      test(
        'then a forged signature is rejected by the server',
        () async {
          final algorithm = Ed25519();
          final keyPair = await algorithm.newKeyPair();
          final publicKey = await keyPair.extractPublicKey();
          final keyId = await endpoints.quorum.registerSigningKey(
            asUser('approverA'),
            base64Encode(publicKey.bytes),
          );
          final room = await endpoints.quorum.getRoom(
            asUser('admin'),
            created.requestId,
          );

          await expectLater(
            endpoints.quorum.signRequest(
              asUser('approverA'),
              requestId: created.requestId,
              keyId: keyId,
              signature: base64Encode(List.filled(64, 7)),
              accessCode: room.accessCode!,
            ),
            throwsA(isA<QuorumException>()),
          );
        },
      );

      test(
        'then only the admin sees the rotating access code',
        () async {
          final adminRoom = await endpoints.quorum.getRoom(
            asUser('admin'),
            created.requestId,
          );
          expect(adminRoom.accessCode, isNotNull);
          expect(adminRoom.accessCodeExpiresAt, isNotNull);

          // Approvers must be given the code out-of-band — the room state
          // never hands it to them.
          final approverRoom = await endpoints.quorum.getRoom(
            asUser('approverA'),
            created.requestId,
          );
          expect(approverRoom.accessCode, isNull);
          expect(approverRoom.accessCodeExpiresAt, isNull);
        },
      );

      test('then a wrong room access code is rejected (fail closed)', () async {
        final algorithm = Ed25519();
        final keyPair = await algorithm.newKeyPair();
        final publicKey = await keyPair.extractPublicKey();
        final keyId = await endpoints.quorum.registerSigningKey(
          asUser('approverA'),
          base64Encode(publicKey.bytes),
        );
        final payload =
            'QuorumKey/approval/v1\n'
            'requestId=${created.requestId}\n'
            'requestHash=${created.requestHash}';
        final signature = await algorithm.sign(
          utf8.encode(payload),
          keyPair: keyPair,
        );
        await expectLater(
          endpoints.quorum.signRequest(
            asUser('approverA'),
            requestId: created.requestId,
            keyId: keyId,
            signature: base64Encode(signature.bytes),
            accessCode: 'ZZZZZZ',
          ),
          throwsA(isA<QuorumException>()),
        );
      });

      test(
        'then a code from a previous 120-second window is rejected',
        () async {
          // Materialize the per-request secret, then recompute what the
          // code *was* in the previous window — it must fail closed now.
          await endpoints.quorum.getRoom(asUser('admin'), created.requestId);
          final state = await RotatingRoomCode.db.findFirstRow(
            session,
            where: (t) => t.requestId.equals(created.requestId),
          );
          expect(state, isNotNull);

          String codeForWindow(int windowIndex) {
            const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
            final digest = crypto.Hmac(
              crypto.sha1,
              base64Decode(state!.codeSecret),
            ).convert(utf8.encode('QuorumKey/room-code/v1:$windowIndex'));
            return List.generate(
              6,
              (i) => alphabet[digest.bytes[i] % alphabet.length],
            ).join();
          }

          const windowMs = 120000;
          final currentIndex =
              DateTime.now().millisecondsSinceEpoch ~/ windowMs;
          final oldCode = codeForWindow(currentIndex - 1);
          final currentCode = codeForWindow(currentIndex);
          expect(oldCode, isNot(currentCode));

          await expectLater(
            endpoints.quorum.signRequest(
              asUser('approverA'),
              requestId: created.requestId,
              keyId: 1,
              signature: 'AAAA',
              accessCode: oldCode,
            ),
            throwsA(isA<QuorumException>()),
          );
        },
      );

      test(
        'then signatures alone do not approve — the coordinated signal is required',
        () async {
          final algorithm = Ed25519();
          final access = await endpoints.quorum.getRoom(
            asUser('admin'),
            created.requestId,
          );
          for (final key in ['approverA', 'approverB', 'approverC']) {
            final keyPair = await algorithm.newKeyPair();
            final publicKey = await keyPair.extractPublicKey();
            final keyId = await endpoints.quorum.registerSigningKey(
              asUser(key),
              base64Encode(publicKey.bytes),
            );
            final payload =
                'QuorumKey/approval/v1\n'
                'requestId=${created.requestId}\n'
                'requestHash=${created.requestHash}';
            final signature = await algorithm.sign(
              utf8.encode(payload),
              keyPair: keyPair,
            );
            await endpoints.quorum.signRequest(
              asUser(key),
              requestId: created.requestId,
              keyId: keyId,
              signature: base64Encode(signature.bytes),
              accessCode: access.accessCode!,
            );
          }

          final room = await endpoints.quorum.getRoom(
            asUser('approverA'),
            created.requestId,
          );
          expect(room.status.name, ApprovalStatus.pending.name);
          expect(room.signedCount, 3);
          expect(room.motionNonce, isNotNull);
          expect(room.canSubmitMotion, isTrue);

          // Wrong nonce is refused.
          await expectLater(
            endpoints.quorum.submitMotion(
              asUser('approverA'),
              requestId: created.requestId,
              nonce: 'WRONGNONCE',
              demoFallback: true,
            ),
            throwsA(isA<QuorumException>()),
          );

          // Each approver confirms the signal; the last one approves.
          for (final key in ['approverA', 'approverB', 'approverC']) {
            final state = await endpoints.quorum.getRoom(
              asUser(key),
              created.requestId,
            );
            final result = await endpoints.quorum.submitMotion(
              asUser(key),
              requestId: created.requestId,
              nonce: state.motionNonce!,
              demoFallback: true,
            );
            if (key == 'approverC') {
              expect(result.status.name, ApprovalStatus.approved.name);
            } else {
              expect(result.status.name, ApprovalStatus.pending.name);
            }
          }
        },
      );

      test(
        'then only admin can archive, and archiving closes the room',
        () async {
          await expectLater(
            endpoints.quorum.archiveRequest(
              asUser('approverA'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );
          await expectLater(
            endpoints.quorum.archiveRequest(
              asUser('auditor'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );

          final room = await endpoints.quorum.archiveRequest(
            asUser('admin'),
            created.requestId,
          );
          expect(room.status.name, ApprovalStatus.archived.name);

          // The room is closed: an assigned approver can no longer sign.
          await expectLater(
            endpoints.quorum.signRequest(
              asUser('approverA'),
              requestId: created.requestId,
              keyId: 1,
              signature: 'AAAA',
              accessCode: 'XXXXXX',
            ),
            throwsA(isA<QuorumException>()),
          );

          // Archived requests leave the active list.
          final active = await endpoints.quorum.listActiveRequests(
            asUser('admin'),
          );
          expect(
            active.where((r) => r.requestId == created.requestId),
            isEmpty,
          );

          // Archiving twice is refused.
          await expectLater(
            endpoints.quorum.archiveRequest(
              asUser('admin'),
              created.requestId,
            ),
            throwsA(isA<QuorumException>()),
          );
        },
      );

      test(
        'then joining an archived request is denied and audited',
        () async {
          await endpoints.quorum.archiveRequest(
            asUser('admin'),
            created.requestId,
          );

          await expectLater(
            endpoints.quorum.joinRoom(asUser('approverA'), created.roomCode),
            throwsA(
              isA<QuorumException>().having(
                (e) => e.message,
                'message',
                contains('archived'),
              ),
            ),
          );
          await expectLater(
            endpoints.quorum.getRoom(asUser('approverA'), created.requestId),
            throwsA(isA<QuorumException>()),
          );

          final entries = await endpoints.quorum.listAudit(asUser('admin'));
          final denied = entries.where((e) => e.action == 'access_denied');
          expect(denied, hasLength(1));
          expect(denied.single.requestId, created.requestId);
          expect(denied.single.details, contains(created.roomCode));
        },
      );

      test('then the audit chain verifies and detects tampering', () async {
        final ok = await endpoints.quorum.verifyAuditChain(asUser('admin'));
        expect(ok.valid, isTrue);
        expect(ok.checked, greaterThanOrEqualTo(1));

        await expectLater(
          endpoints.quorum.verifyAuditChain(asUser('approverA')),
          throwsA(isA<QuorumException>()),
        );

        // Tamper with a stored entry directly — verification must notice.
        final entries = await AuditEntry.db.find(
          session,
          orderBy: (t) => t.id.asc(),
        );
        final victim = entries.first;
        await AuditEntry.db.updateRow(
          session,
          victim..details = 'tampered',
        );
        final bad = await endpoints.quorum.verifyAuditChain(
          asUser('auditor'),
        );
        expect(bad.valid, isFalse);
        expect(bad.firstBadId, victim.id);
      });

      test('then expired requests leave the active list', () async {
        // Force the request past its deadline directly in the database.
        final row = await ApprovalRequest.db.findById(
          session,
          created.requestId,
        );
        await ApprovalRequest.db.updateRow(
          session,
          row!
            ..expiresAt = DateTime.now().subtract(
              const Duration(minutes: 1),
            ),
        );

        final active = await endpoints.quorum.listActiveRequests(
          asUser('admin'),
        );
        expect(
          active.where((r) => r.requestId == created.requestId),
          isEmpty,
        );

        // Listing marked it expired and wrote the audit entry.
        final stored = await ApprovalRequest.db.findById(
          session,
          created.requestId,
        );
        expect(stored?.status, ApprovalStatus.expired);
        final audit = await endpoints.quorum.listAudit(asUser('admin'));
        expect(audit.any((e) => e.action == 'request_expired'), isTrue);
      });

      test(
        'then deleting an account removes the user, keys, and seats',
        () async {
          // deleteMyAccount removes the real auth user too, so create one.
          final authUser = await AuthServices.instance.authUsers.create(
            session,
          );
          final key = 'deletable';
          userIds[key] = authUser.id.uuid;
          await addUser(
            key,
            'Deletable User',
            UserRole.approver,
            authUserId: authUser.id,
          );
          // A request created now seats the deletable approver; deleting the
          // account must cancel it and remove the seat.
          final request = await endpoints.quorum.createRequest(
            asUser('admin'),
            title: 'Pending request',
            description: 'd',
            changesSummary: 'Rotate edge cipher suites',
            productName: 'CoreLedger',
            bankGroup: BankGroup.coreBanking,
            targetEnvironment: 'production',
          );
          await endpoints.quorum.registerSigningKey(
            asUser(key),
            base64Encode(List.filled(32, 1)),
          );

          await endpoints.quorum.deleteMyAccount(asUser(key));

          expect(
            await AppUser.db.findFirstRow(
              session,
              where: (t) => t.authUserId.equals(authUser.id),
            ),
            isNull,
          );
          final cancelled = await ApprovalRequest.db.findById(
            session,
            request.requestId,
          );
          expect(cancelled?.status, ApprovalStatus.cancelled);
          expect(
            await SigningKey.db.find(
              session,
              where: (t) => t.authUserId.equals(authUser.id),
            ),
            isEmpty,
          );
          expect(
            await RequestApprover.db.find(
              session,
              where: (t) => t.authUserId.equals(authUser.id),
            ),
            isEmpty,
          );
          // The auth user itself is gone as well.
          await expectLater(
            AuthServices.instance.authUsers.get(
              session,
              authUserId: authUser.id,
            ),
            throwsA(isA<AuthUserNotFoundException>()),
          );
        },
      );

      group('when an account is archived', () {
        test(
          'then only admin can list the directory or change archives',
          () async {
            await expectLater(
              endpoints.quorum.listUserDirectory(asUser('approverA')),
              throwsA(isA<QuorumException>()),
            );
            await expectLater(
              endpoints.quorum.listUserDirectory(asUser('auditor')),
              throwsA(isA<QuorumException>()),
            );
            await expectLater(
              endpoints.quorum.setUserArchived(
                asUser('approverA'),
                'approverb@quorumkey.test',
                archived: true,
              ),
              throwsA(isA<QuorumException>()),
            );
            await expectLater(
              endpoints.quorum.setUserArchived(
                asUser('auditor'),
                'approverb@quorumkey.test',
                archived: true,
              ),
              throwsA(isA<QuorumException>()),
            );
          },
        );

        test('then admin cannot archive their own account', () async {
          await expectLater(
            endpoints.quorum.setUserArchived(
              asUser('admin'),
              'admin@quorumkey.test',
              archived: true,
            ),
            throwsA(
              isA<QuorumException>().having(
                (e) => e.message,
                'message',
                contains('own account'),
              ),
            ),
          );
        });

        test(
          'then an archived approver cannot sign in or use the app',
          () async {
            await endpoints.quorum.setUserArchived(
              asUser('admin'),
              'approverb@quorumkey.test',
              archived: true,
            );

            final stored = await AppUser.db.findFirstRow(
              session,
              where: (t) => t.email.equals('approverB@quorumkey.test'),
            );
            expect(stored?.isArchived, isTrue);

            // Password login is refused before credentials are checked.
            await expectLater(
              endpoints.emailIdp.login(
                sessionBuilder,
                email: 'approverB@quorumkey.test',
                password: 'anything',
              ),
              throwsA(
                isA<QuorumException>().having(
                  (e) => e.message,
                  'message',
                  contains('archived'),
                ),
              ),
            );

            // Any live session loses access on its next call.
            await expectLater(
              endpoints.quorum.getMe(asUser('approverB')),
              throwsA(
                isA<QuorumException>().having(
                  (e) => e.message,
                  'message',
                  contains('archived'),
                ),
              ),
            );
            await expectLater(
              endpoints.quorum.listActiveRequests(asUser('approverB')),
              throwsA(isA<QuorumException>()),
            );

            final audit = await endpoints.quorum.listAudit(asUser('admin'));
            expect(
              audit.any(
                (e) =>
                    e.action == 'user_archived' &&
                    (e.details ?? '').contains('approverB@quorumkey.test'),
              ),
              isTrue,
            );
          },
        );

        test('then restoring an account re-enables access', () async {
          await endpoints.quorum.setUserArchived(
            asUser('admin'),
            'approverb@quorumkey.test',
            archived: true,
          );
          await endpoints.quorum.setUserArchived(
            asUser('admin'),
            'approverB@quorumkey.test',
            archived: false,
          );

          final stored = await AppUser.db.findFirstRow(
            session,
            where: (t) => t.email.equals('approverB@quorumkey.test'),
          );
          expect(stored?.isArchived, isFalse);
          final me = await endpoints.quorum.getMe(asUser('approverB'));
          expect(me?.email, 'approverB@quorumkey.test');
        });

        test('then the directory lists sanitized account rows', () async {
          final directory = await endpoints.quorum.listUserDirectory(
            asUser('admin'),
          );
          final approverB = directory.firstWhere(
            (u) => u.email == 'approverB@quorumkey.test',
          );
          expect(approverB.displayName, 'Dev Okafor');
          expect(approverB.role, UserRole.approver);
          expect(approverB.isArchived, isFalse);
        });
      });
    });
  });
}
