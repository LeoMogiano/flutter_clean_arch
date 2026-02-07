///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEsBo with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEsBo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.esBo,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es-BO>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsEsBo _root = this; // ignore: unused_field

	@override 
	TranslationsEsBo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEsBo(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsLoginEsBo login = _TranslationsLoginEsBo._(_root);
  
   @override
   String get appName => throw UnimplementedError();
}

// Path: login
class _TranslationsLoginEsBo implements TranslationsLoginEn {
	_TranslationsLoginEsBo._(this._root);

	final TranslationsEsBo _root; // ignore: unused_field

	// Translations
	@override String get button => 'Ingresar';
  
   @override
   String get title => throw UnimplementedError();
}

/// The flat map containing all translations for locale <es-BO>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEsBo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'login.button' => 'Ingresar',
			_ => null,
		};
	}
}
