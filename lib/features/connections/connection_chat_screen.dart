import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../state/app_scope.dart';

class ConnectionChatScreen extends StatefulWidget {
  const ConnectionChatScreen({
    super.key,
    required this.connectionId,
  });

  final int connectionId;

  @override
  State<ConnectionChatScreen> createState() => _ConnectionChatScreenState();
}

class _ConnectionChatScreenState extends State<ConnectionChatScreen> {
  final _msgCtrl = TextEditingController();
  ConnectionDetailDto? _detail;
  bool _loading = true;
  bool _busy = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_detail == null && _loading) {
      _load();
    }
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final state = AppScope.read(context);
    try {
      final fetched = await state.api.getConnectionDetail(
        token: state.authToken!,
        connectionId: widget.connectionId,
      );
      if (mounted) {
        setState(() {
          _detail = fetched;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.formatError(e))),
        );
      }
    }
  }

  Future<void> _send() async {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty || _busy) return;
    setState(() => _busy = true);
    final state = AppScope.read(context);
    try {
      final updated = await state.sendConnectionMessage(
        connectionId: widget.connectionId,
        body: text,
      );
      _msgCtrl.clear();
      if (mounted) setState(() => _detail = updated);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.formatError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openReviewDialog(PublicUserDto peer) async {
    var selectedRating = 5;
    final feedbackCtrl = TextEditingController();

    final submitted = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Rate ${peer.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Verified exchange review (1 to 5 stars). One review per completed exchange.',
                style: TextStyle(fontSize: 12.5, color: AppColors.inkSecondary),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  final star = i + 1;
                  return IconButton(
                    onPressed: () =>
                        setDialogState(() => selectedRating = star),
                    icon: Icon(
                      star <= selectedRating
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: AppColors.warning,
                      size: 32,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: feedbackCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Written Feedback (Optional)',
                  hintText: 'Component condition, accuracy of specs, handoff...',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final state = AppScope.read(context);
                try {
                  await state.submitReview(
                    connectionId: widget.connectionId,
                    rating: selectedRating,
                    feedback: feedbackCtrl.text,
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop(true);
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.formatError(e))),
                    );
                  }
                }
              },
              child: const Text('Submit Review'),
            ),
          ],
        ),
      ),
    );
    feedbackCtrl.dispose();

    if (submitted == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Review submitted and provider rating updated.'),
        ),
      );
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final currentUser = state.currentUser!;

    if (_loading || _detail == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Connection')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final detail = _detail!;
    final conn = detail.connection;
    final isProvider = conn.providerId == currentUser.id;
    final peer = isProvider ? detail.requester : detail.provider;
    final myConfirmed = isProvider
        ? conn.providerConfirmedComplete
        : conn.requesterConfirmedComplete;
    final isClosed = conn.status == 'rejected' || conn.status == 'cancelled';

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              peer.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            Text(
              detail.listingTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.inkSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh messages',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // Exchange Status & Authorized Contact Panel
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: AppColors.surfaceSubtle,
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: conn.status == 'completed'
                            ? AppColors.successSoft
                            : AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        conn.status.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: conn.status == 'completed'
                              ? AppColors.success
                              : AppColors.primaryDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        conn.pickupWindow,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),

                // Authorized contact info (ONLY shown after backend accepts)
                if (peer.authorizedEmail != null ||
                    peer.authorizedPhone != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.lock_open_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Authorized contact: ${peer.authorizedEmail ?? ''}${peer.authorizedPhone != null ? ' · ${peer.authorizedPhone}' : ''}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 10),

                // Contextual State-Machine Actions
                if (conn.status == 'pending' && isProvider)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final u = await state.respondToConnection(
                              connectionId: conn.id!,
                              accept: false,
                            );
                            if (mounted) setState(() => _detail = u);
                          },
                          child: const Text('Decline'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          onPressed: () async {
                            final u = await state.respondToConnection(
                              connectionId: conn.id!,
                              accept: true,
                            );
                            if (mounted) setState(() => _detail = u);
                          },
                          child: const Text('Accept Connection'),
                        ),
                      ),
                    ],
                  )
                else if (conn.status == 'pending' && !isProvider)
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Waiting for provider to accept your request.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppColors.inkSecondary,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final u = await state.cancelConnection(conn.id!);
                          if (mounted) setState(() => _detail = u);
                        },
                        child: const Text('Cancel'),
                      ),
                    ],
                  )
                else if (conn.status == 'accepted')
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: myConfirmed
                              ? null
                              : () async {
                                  final u = await state
                                      .confirmExchangeCompletion(conn.id!);
                                  if (mounted) setState(() => _detail = u);
                                },
                          icon: const Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                          ),
                          label: Text(
                            myConfirmed
                                ? 'Waiting for ${peer.name.split(' ').first} to Confirm'
                                : 'Confirm Exchange Complete',
                          ),
                        ),
                      ),
                    ],
                  )
                else if (conn.status == 'completed' && detail.canReview)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _openReviewDialog(peer),
                      icon: const Icon(Icons.star_rounded, size: 18),
                      label: Text('Leave Verified Rating for ${peer.name}'),
                    ),
                  )
                else if (conn.status == 'completed' && detail.hasReviewed)
                  const Row(
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: AppColors.success,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Exchange completed · You submitted a verified review.',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          // Message List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              itemCount: detail.messages.length,
              itemBuilder: (context, index) {
                final msg = detail.messages[index];
                if (msg.isSystem) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceMuted,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          msg.body,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.inkSecondary,
                          ),
                        ),
                      ),
                    ),
                  );
                }

                final mine = msg.senderId == currentUser.id;
                return Align(
                  alignment:
                      mine ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.78,
                    ),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: mine ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(mine ? 16 : 4),
                        bottomRight: Radius.circular(mine ? 4 : 16),
                      ),
                      border: mine ? null : Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          msg.body,
                          style: TextStyle(
                            color: mine ? Colors.white : AppColors.navy,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          Formatters.timeAgo(msg.sentAt),
                          style: TextStyle(
                            fontSize: 10.5,
                            color: mine
                                ? Colors.white.withAlpha(185)
                                : AppColors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          if (!isClosed)
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _msgCtrl,
                        onSubmitted: (_) => _send(),
                        decoration: const InputDecoration(
                          hintText: 'Message to coordinate exchange...',
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      onPressed: _busy ? null : _send,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(46, 46),
                      ),
                      icon: const Icon(Icons.send_rounded, size: 20),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
