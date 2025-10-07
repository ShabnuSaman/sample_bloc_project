import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample_bloc_project/bloc_layer/library_bloc/library_bloc.dart';
import '../bloc_layer/library_bloc/library_state.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Library"),
      ),
      body: BlocConsumer<LibraryBloc, LibraryState>(
        listener: (context, state) {
          if (state is LibraryErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        builder: (context, state) {
          if (state is LibraryInitialState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is LibraryErrorState) {
            return Center(child: Text(state.errorMessage));
          }

          if (state is LibrarySuccessState) {
            if (state.libraryData.isEmpty) {
              return const Center(child: Text("No books available"));
            }

            return ListView.builder(
              itemCount: state.libraryData.length,
              itemBuilder: (context, index) {
                final book = state.libraryData[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          child: Text(
                            _getLanguageInitial(
                              book.masterId?.language?.language ?? '',
                            ),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${book.accessionNo} - ${book.masterId?.bookName ?? ''}',
                                style: Theme.of(context).textTheme.titleMedium,
                                softWrap: true,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                book.masterId?.authorName ?? '',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Pages: ${book.masterId?.noOfPages ?? "N/A"}',
                                    style: Theme.of(context).textTheme.labelSmall,
                                  ),
                                  Text(
                                    'Shelf No: ${book.rackNo ?? "-"}',
                                    style: Theme.of(context).textTheme.labelSmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  String _getLanguageInitial(String language) {
    switch (language.toLowerCase()) {
      case 'english':
        return 'A';
      case 'hindi':
        return 'अ';
      case 'malayalam':
        return 'മ';
      case 'tamil':
        return 'த';
      case 'arabic':
        return 'ع';
      default:
        return '🌍';
    }
  }
}
