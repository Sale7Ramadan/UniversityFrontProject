import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Master-data/sections/data/service/sections_api_service.dart';
import 'sections_state.dart';

class SectionsCubit extends Cubit<SectionsState> {
  final SectionsApiService api;

  SectionsCubit(this.api) : super(SectionsInitial());

  Future<void> loadSections() async {
    print('🌍 SectionsCubit.loadSections CALLED');
    emit(SectionsLoading());

    try {
      final data = await api.getSections();
      print('✅ SECTIONS API RESULT: ${data.length}');
      emit(SectionsLoaded(data));
    } catch (e) {
      print('❌ SECTIONS API ERROR: $e');
      emit(SectionsError('فشل تحميل الأقسام'));
    }
  }
}
