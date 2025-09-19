import 'package:blocapp/data/contact.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactBloc() : super(ContactInitial()) {
    on<LoadContacts>((event, emit) async {
      emit(ContactLoading());
      await Future.delayed(const Duration(seconds: 1)); // simulate API
      emit(ContactLoaded(mockContacts));
    });
  }
}
