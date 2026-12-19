class Formatters {
  Formatters._();

  static String timeAgo(DateTime timestamp, {DateTime? now}) {
    final reference = (now ?? DateTime.now()).toUtc();
    final diff = reference.difference(timestamp.toUtc());

    if (diff.inSeconds < 45) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    final months = (diff.inDays / 30).floor();
    return '${months}mo ago';
  }

  static String priceInr({
    required String pricingType,
    required int priceInr,
  }) {
    if (pricingType == 'free' || priceInr <= 0) {
      return 'Free';
    }
    final formatted = _formatIndianNumber(priceInr);
    if (pricingType == 'negotiable') {
      return '₹$formatted (Negotiable)';
    }
    return '₹$formatted';
  }

  static String priceCompact({
    required String pricingType,
    required int priceInr,
  }) {
    if (pricingType == 'free' || priceInr <= 0) return 'Free';
    return '₹${_formatIndianNumber(priceInr)}';
  }

  static String _formatIndianNumber(int value) {
    final str = value.toString();
    if (str.length <= 3) return str;
    final lastThree = str.substring(str.length - 3);
    var rest = str.substring(0, str.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    return '${parts.join(',')},$lastThree';
  }

  static String accountAge(DateTime joinedAt) {
    final days = DateTime.now().toUtc().difference(joinedAt.toUtc()).inDays;
    if (days < 1) return 'Joined today';
    if (days < 30) return '$days d on RELIFE';
    final months = (days / 30).floor();
    if (months < 12) return '$months mo on RELIFE';
    final years = (months / 12).floor();
    return '$years yr on RELIFE';
  }
}
