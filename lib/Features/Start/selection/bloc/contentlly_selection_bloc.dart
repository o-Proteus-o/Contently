import 'package:contently/Features/Start/selection/Widgets/selection_model.dart';
import 'package:contently/Features/Start/selection/bloc/contentlly_selection_event.dart';
import 'package:contently/Features/Start/selection/bloc/contentlly_selection_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'content_type_model.dart';

// part 'content_type_event.dart';
// part 'content_type_state.dart';

class ContentTypeBloc extends Bloc<ContentTypeEvent, ContentTypeState> {
  ContentTypeBloc() : super(ContentTypeInitial()) {
    on<LoadContentTypes>(_onLoadContentTypes);
    on<ToggleContentTypeSelection>(_onToggleContentTypeSelection);
  }

  void _onLoadContentTypes(
    LoadContentTypes event,
    Emitter<ContentTypeState> emit,
  ) {
    final types = [
      ContentType(
        name: 'Education',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/8778/8778525.png',
      ),
      ContentType(
        name: 'Movies & TV',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/4688/4688927.png',
      ),
      ContentType(
        name: 'Sports',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/5564/5564944.png',
      ),
      ContentType(
        name: 'Books & Literature',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2538/2538634.png',
      ),
      ContentType(
        name: 'Gaming',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2331/2331852.png',
      ),
      ContentType(
        name: 'Technology',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/9028/9028697.png',
      ),
      ContentType(
        name: 'Health & Fitness',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2382/2382461.png',
      ),
      ContentType(
        name: 'Food & Cooking',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/706/706164.png',
      ),
      ContentType(
        name: 'Travel',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2200/2200326.png',
      ),
      ContentType(
        name: 'Music',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2995/2995101.png',
      ),
      ContentType(
        name: 'Fashion & Beauty',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/18752/18752794.png',
      ),
      ContentType(
        name: 'Business & Finance',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/4256/4256900.png',
      ),
      ContentType(
        name: 'Science',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/6747/6747083.png',
      ),
      ContentType(
        name: 'Motivation & Self-Help',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/6179/6179902.png',
      ),
      ContentType(
        name: 'Comedy & \nEntertainment',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/8326/8326264.png',
      ),
      ContentType(
        name: 'Art & Design',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2400/2400597.png',
      ),
      ContentType(
        name: 'Photography',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/1042/1042339.png',
      ),
      ContentType(
        name: 'Lifestyle & Vlogs',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/10232/10232317.png',
      ),
      ContentType(
        name: 'News & Politics',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/2540/2540832.png',
      ),
      ContentType(
        name: 'Podcasts & Talk Shows',
        imageUrl: 'https://cdn-icons-png.flaticon.com/128/564/564426.png',
      ),
    ];
    emit(ContentTypeLoaded(types));
  }

  void _onToggleContentTypeSelection(
    ToggleContentTypeSelection event,
    Emitter<ContentTypeState> emit,
  ) {
    if (state is ContentTypeLoaded) {
      final currentState = state as ContentTypeLoaded;
      final currentlySelectedCount = currentState.types
          .where((type) => type.isSelected)
          .length;

      // Check if user is trying to select more than 2 items
      if (!event.type.isSelected && currentlySelectedCount >= 1) {
        return; // Don't allow selection if already 2 are selected
      }

      final updatedList = currentState.types.map((type) {
        if (type.name == event.type.name) {
          return type.copyWith(isSelected: !type.isSelected);
        }
        return type;
      }).toList();
      emit(ContentTypeLoaded(updatedList));
    }
  }
}
