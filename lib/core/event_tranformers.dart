import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

class _DebounceStreamTransformer<T> extends StreamTransformerBase<T, T> {
  final Duration duration;
  _DebounceStreamTransformer(this.duration);

  @override
  Stream<T> bind(Stream<T> stream) {
    late StreamController<T> controller;
    Timer? timer;
    StreamSubscription<T>? sub;

    void onData(T data) {
      timer?.cancel();
      timer = Timer(duration, () => controller.add(data));
    }

    void onDone() {
      timer?.cancel();
      controller.close();
    }

    void onError(Object error, StackTrace st) {
      controller.addError(error, st);
    }

    controller = StreamController<T>(
      onCancel: () async {
        timer?.cancel();
        await sub?.cancel();
      },
    );

    sub = stream.listen(onData, onError: onError, onDone: onDone);
    return controller.stream;
  }
}

extension _DebounceExt<T> on Stream<T> {
  Stream<T> debounce(Duration d) => transform(_DebounceStreamTransformer<T>(d));
}

EventTransformer<E> restartable<E>() {
  return (events, mapper) {
    late StreamController<E> controller;
    StreamSubscription<E>? eventsSub;
    StreamSubscription<E>? currentMappedSub;

    controller = StreamController<E>(
      onListen: () {
        eventsSub = events.listen(
              (event) async {
            // hủy request trước đó
            await currentMappedSub?.cancel();
            currentMappedSub = mapper(event).listen(
              controller.add,
              onError: controller.addError,
              onDone: () {},
              cancelOnError: false,
            );
          },
          onError: controller.addError,
          onDone: () async {
            await currentMappedSub?.cancel();
            await controller.close();
          },
          cancelOnError: false,
        );
      },
      onCancel: () async {
        await currentMappedSub?.cancel();
        await eventsSub?.cancel();
      },
    );

    return controller.stream;
  };
}

EventTransformer<E> debounceRestartable<E>(Duration duration) {
  return (events, mapper) => events
      .debounce(duration)
      .transform<E>(StreamTransformer.fromBind((e) => restartable<E>()(e, mapper)));
}

EventTransformer<E> debounceOnly<E>(Duration duration) {
  return (events, mapper) => events
      .debounce(duration)
      .asyncExpand(mapper);
}
