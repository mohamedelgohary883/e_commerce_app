import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/fake_local_storage.dart';

void main() {
  test('toggle adds and removes favorites while persisting them', () async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    final FavoritesCubit cubit = FavoritesCubit(storage);
    addTearDown(cubit.close);

    expect(cubit.state.isEmpty, isTrue);
    expect(cubit.isFavorite('p1'), isFalse);

    cubit.toggleFavorite('p1');
    expect(cubit.isFavorite('p1'), isTrue);
    expect(cubit.state.productIds, unorderedEquals(<String>['p1']));
    await pumpEventQueue();
    expect(storage.favoriteIds, <String>['p1']);

    cubit.toggleFavorite('p2');
    await pumpEventQueue();
    expect(cubit.state.productIds, unorderedEquals(<String>['p1', 'p2']));
    expect(storage.favoriteIds, unorderedEquals(<String>['p1', 'p2']));

    cubit.toggleFavorite('p1');
    await pumpEventQueue();
    expect(cubit.isFavorite('p1'), isFalse);
    expect(cubit.state.productIds, unorderedEquals(<String>['p2']));
    expect(storage.favoriteIds, <String>['p2']);
  });

  test('restores persisted favorites in a new cubit', () async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    final FavoritesCubit first = FavoritesCubit(storage);
    addTearDown(first.close);

    first.toggleFavorite('p1');
    first.toggleFavorite('p2');
    await pumpEventQueue();

    final FavoritesCubit second = FavoritesCubit(storage);
    addTearDown(second.close);
    expect(second.state.productIds, unorderedEquals(<String>['p1', 'p2']));
    expect(second.isFavorite('p1'), isTrue);
    expect(second.isFavorite('p2'), isTrue);

    second.removeFavorite('p1');
    await pumpEventQueue();
    expect(second.isFavorite('p1'), isFalse);

    final FavoritesCubit third = FavoritesCubit(storage);
    addTearDown(third.close);
    expect(third.state.productIds, unorderedEquals(<String>['p2']));
  });

  test('ignores duplicate, padded, and empty ids', () async {
    final FakeLocalStorageService storage = FakeLocalStorageService(
      favoriteIds: <String>['p1', 'p1', ' p2 ', '', '   '],
    );
    final FavoritesCubit cubit = FavoritesCubit(storage);
    addTearDown(cubit.close);

    expect(cubit.state.productIds, unorderedEquals(<String>['p1', 'p2']));
    expect(storage.favoriteWrites, 0);

    cubit.addFavorite('p1');
    cubit.addFavorite(' p1 ');
    cubit.toggleFavorite('   ');
    cubit.toggleFavorite(null);
    await pumpEventQueue();
    expect(storage.favoriteWrites, 0);
    expect(cubit.state.productIds, unorderedEquals(<String>['p1', 'p2']));

    cubit.addFavorite(' p3 ');
    await pumpEventQueue();
    expect(cubit.state.productIds, unorderedEquals(<String>['p1', 'p2', 'p3']));
    expect(storage.favoriteIds, unorderedEquals(<String>['p1', 'p2', 'p3']));
    expect(storage.favoriteWrites, 1);
  });
}
