import 'dart:async';

import 'package:flutter/material.dart';

import '../domain/value_objects/paged_result.dart';
import 'async_loader.dart';
import 'error_message.dart';
import 'feedback.dart';
import 'l10n.dart';

class PagedListController extends ChangeNotifier {
  void reload() => notifyListeners();
}

/// Lista con búsqueda, scroll infinito y arrastrar para recargar.
class PagedListView<T> extends StatefulWidget {
  const PagedListView({
    super.key,
    required this.load,
    required this.itemBuilder,
    this.controller,
    this.emptyText,
  });

  final Future<PagedResult<T>> Function(int page, String filter) load;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final PagedListController? controller;
  final String? emptyText;

  @override
  State<PagedListView<T>> createState() => _PagedListViewState<T>();
}

class _PagedListViewState<T> extends State<PagedListView<T>> {
  final _items = <T>[];
  Timer? _debounce;
  Object? _error;
  String _filter = '';
  int _page = 0;
  int _total = 0;
  bool _loading = false;

  /// Descarta respuestas de una búsqueda o recarga anterior.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_reload);
    _reload();
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_reload);
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _reload() {
    _generation++;
    _loading = false;
    return _fetch(reset: true);
  }

  Future<void> _fetch({bool reset = false}) async {
    if (_loading) return;
    final generation = _generation;
    final page = reset ? 1 : _page + 1;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await widget.load(page, _filter);
      if (!mounted || generation != _generation) return;
      setState(() {
        if (reset) _items.clear();
        _items.addAll(result.items);
        _page = page;
        _total = result.total;
        _loading = false;
      });
    } catch (error) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _error = error;
        _loading = false;
      });
      if (_items.isNotEmpty) showError(context, error);
    }
  }

  void _onSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      _filter = value;
      _reload();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
              hintText: context.l10n.search,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
            ),
            onChanged: _onSearch,
          ),
        ),
        Expanded(
          child: RefreshIndicator(onRefresh: _reload, child: _body(context)),
        ),
      ],
    );
  }

  Widget _body(BuildContext context) {
    if (_items.isEmpty) {
      if (_loading) return const Center(child: CircularProgressIndicator());
      if (_error != null) {
        return ErrorRetry(
          message: errorMessage(context.l10n, _error!),
          onRetry: _reload,
        );
      }
      return ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              widget.emptyText ?? context.l10n.noRecords,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    }

    final hasMore = _items.length < _total;
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: _items.length + (hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < _items.length) {
          return widget.itemBuilder(context, _items[index]);
        }
        if (_error != null) {
          return TextButton(onPressed: _fetch, child: Text(context.l10n.retry));
        }
        if (!_loading) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _fetch();
          });
        }
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
