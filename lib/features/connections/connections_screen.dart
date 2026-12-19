import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/empty_state.dart';
import '../../state/app_scope.dart';
import 'connection_chat_screen.dart';

class ConnectionsScreen extends StatefulWidget {
  const ConnectionsScreen({super.key});

  @override
  State<ConnectionsScreen> createState() => _ConnectionsScreenState();
}

class _ConnectionsScreenState extends State<ConnectionsScreen> {
  int _filterTab = 0; // 0: Incoming, 1: Sent, 2: Accepted & Completed

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final uid = state.currentUser!.id;
    final all = state.connections;

    final incoming = all
        .where(
          (c) =>
              c.connection.providerId == uid &&
              c.connection.status == 'pending',
        )
        .toList();
    final sent = all
        .where(
          (c) =>
              c.connection.requesterId == uid &&
              c.connection.status == 'pending',
        )
        .toList();
    final activeOrDone = all
        .where((c) => c.connection.status != 'pending')
        .toList();

    final displayed = switch (_filterTab) {
      0 => incoming,
      1 => sent,
      _ => activeOrDone,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect & Exchanges'),
        actions: [
          IconButton(
            tooltip: 'Refresh connections',
            onPressed: state.refreshConnections,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text('Incoming (${incoming.length})'),
                    selected: _filterTab == 0,
                    onSelected: (_) => setState(() => _filterTab = 0),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('Sent (${sent.length})'),
                    selected: _filterTab == 1,
                    onSelected: (_) => setState(() => _filterTab = 1),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('Accepted & History (${activeOrDone.length})'),
                    selected: _filterTab == 2,
                    onSelected: (_) => setState(() => _filterTab = 2),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: state.refreshConnections,
              child: displayed.isEmpty
                  ? EmptyState(
                      icon: Icons.forum_outlined,
                      title: _filterTab == 0
                          ? 'No incoming requests'
                          : _filterTab == 1
                              ? 'No pending sent requests'
                              : 'No accepted exchanges yet',
                      message:
                          'Discover compatible electronics and send a connection request to coordinate exchange.',
                      actionLabel: 'Explore Discover',
                      onAction: () => state.setTabIndex(1),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: displayed.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = displayed[index];
                        final peer = item.connection.providerId == uid
                            ? item.requester
                            : item.provider;
                        final lastMsg = item.messages.isNotEmpty
                            ? item.messages.last.body
                            : item.connection.initialMessage;
                        return _ConnectionCard(
                          detail: item,
                          peerName: peer.name,
                          lastMessage: lastMsg,
                          isIncomingPending: item.connection.providerId == uid &&
                              item.connection.status == 'pending',
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ConnectionChatScreen(
                                  connectionId: item.connection.id!,
                                ),
                              ),
                            );
                          },
                          onAccept: () => state.respondToConnection(
                            connectionId: item.connection.id!,
                            accept: true,
                          ),
                          onReject: () => state.respondToConnection(
                            connectionId: item.connection.id!,
                            accept: false,
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectionCard extends StatelessWidget {
  const _ConnectionCard({
    required this.detail,
    required this.peerName,
    required this.lastMessage,
    required this.isIncomingPending,
    required this.onTap,
    required this.onAccept,
    required this.onReject,
  });

  final ConnectionDetailDto detail;
  final String peerName;
  final String lastMessage;
  final bool isIncomingPending;
  final VoidCallback onTap;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final status = detail.connection.status;
    final (Color bg, Color fg) = switch (status) {
      'pending' => (AppColors.warningSoft, AppColors.warning),
      'accepted' => (AppColors.primarySoft, AppColors.primaryDark),
      'completed' => (AppColors.successSoft, AppColors.success),
      _ => (AppColors.surfaceMuted, AppColors.inkMuted),
    };

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.primarySoft,
                    child: Text(
                      peerName.isNotEmpty ? peerName[0].toUpperCase() : 'U',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          peerName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          detail.listingTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                lastMessage,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    Formatters.priceCompact(
                      pricingType: detail.listingPricingType,
                      priceInr: detail.listingPriceInr,
                    ),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '· ${detail.connection.pickupWindow}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    Formatters.timeAgo(detail.connection.updatedAt),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              if (isIncomingPending) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onReject,
                        child: const Text('Decline'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: onAccept,
                        child: const Text('Accept'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
