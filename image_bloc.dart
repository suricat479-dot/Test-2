import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:month_4/Test%202/model.dart';
import 'package:month_4/Test%202/repository.dart';

part 'image_event.dart';
part 'image_state.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  Repository _repository= Repository();
  ImageBloc() : super(ImageInitial()) {
    on<LoadImageEvent>((event, emit) async {
      try{
        emit(LoadingImageState());
       final image = await _repository.getImage();
        emit(LoadedImageState(image: image ));

      } catch(e){
        emit(ErrorImageState());
      }
    });
  }
}
