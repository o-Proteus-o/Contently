import 'package:cached_network_image/cached_network_image.dart';
import 'package:contently/Features/Start/selection/bloc/contentlly_selection_bloc.dart';
import 'package:contently/Features/Start/selection/bloc/contentlly_selection_event.dart';
import 'package:contently/Features/Start/selection/bloc/contentlly_selection_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SelectionViewScreen extends StatelessWidget {
  const SelectionViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (_) => ContentTypeBloc()..add(LoadContentTypes()),
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: BlocBuilder<ContentTypeBloc, ContentTypeState>(
            builder: (context, state) {
              if (state is ContentTypeInitial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is ContentTypeLoaded) {
                final types = state.types;
                final selected = types.where((t) => t.isSelected).toList();
                final hasSelection = selected.isNotEmpty;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Let’s personalize your feed",
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Choose one or more content types you create:",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? Colors.white70
                              : Colors.black.withOpacity(0.6),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// Tags Section
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: types.map((type) {
                            final isSelected = type.isSelected;

                            return InkWell(
                              borderRadius: BorderRadius.circular(30),
                              onTap: () => context.read<ContentTypeBloc>().add(
                                ToggleContentTypeSelection(type),
                              ),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: isSelected
                                      ? colorScheme.primary.withOpacity(0.15)
                                      : colorScheme.surface,
                                  border: Border.all(
                                    color: isSelected
                                        ? colorScheme.primary
                                        : Colors.grey.withOpacity(0.3),
                                    width: 1.3,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Optional icon/avatar
                                    if (type.imageUrl.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 6,
                                        ),
                                        child: CircleAvatar(
                                          radius: 10,
                                          backgroundImage:
                                              CachedNetworkImageProvider(
                                                type.imageUrl,
                                              ),
                                        ),
                                      )
                                    else
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 6,
                                        ),
                                        child: Icon(
                                          PhosphorIcons.mapPin(),
                                          size: 16,
                                          color: isSelected
                                              ? colorScheme.primary
                                              : Colors.black54,
                                        ),
                                      ),
                                    Text(
                                      type.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: isSelected
                                            ? colorScheme.primary
                                            : (isDark
                                                  ? Colors.white
                                                  : Colors.black87),
                                      ),
                                    ),
                                    if (isSelected)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 6),
                                        child: Icon(
                                          PhosphorIcons.xCircle(),
                                          size: 16,
                                          color: colorScheme.primary,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                    /// Continue Button
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 56,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: hasSelection
                              ? LinearGradient(
                                  colors: [
                                    colorScheme.primary,
                                    colorScheme.secondary,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.grey.shade300,
                                    Colors.grey.shade300,
                                  ],
                                ),
                          boxShadow: hasSelection
                              ? [
                                  BoxShadow(
                                    color: colorScheme.primary.withOpacity(
                                      0.25,
                                    ),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ]
                              : null,
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: hasSelection
                                ? () {
                                    final selectedNames = selected
                                        .map((e) => e.name)
                                        .toList();
                                    debugPrint(
                                      'Selected Types: $selectedNames',
                                    );
                                    // Get.offAllNamed(AppRoutes.splash, arguments: {
                                    //   'selectedname' : selectedNames
                                    // });
                                  }
                                : null,
                            child: Center(
                              child: Text(
                                hasSelection
                                    ? 'Continue'
                                    : 'Select at least one',
                                style: TextStyle(
                                  color: hasSelection
                                      ? Colors.white
                                      : Colors.grey[600],
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
