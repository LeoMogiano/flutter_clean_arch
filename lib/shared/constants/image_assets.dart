abstract class ImageAssets {
  static const String _base = 'assets/images';

  static final base = _BaseImages();
  static final profile = _ProfileImages();
  static final sales = _SalesImages();
}


class _BaseImages {
  static const String _basePath = '${ImageAssets._base}/base';

  final String logo = '$_basePath/logo.png';
  final String placeholder = '$_basePath/placeholder.png';
}

class _ProfileImages {
  static const String _basePath = '${ImageAssets._base}/profile';

  final String avatar = '$_basePath/avatar.png';
  final String cover = '$_basePath/cover.png';
}

class _SalesImages {
  static const String _basePath = '${ImageAssets._base}/sales';

  final String emptyState = '$_basePath/empty_state.png';
}
