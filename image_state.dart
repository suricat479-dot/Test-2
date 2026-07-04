part of 'image_bloc.dart';

@immutable
sealed class ImageState {}

final class ImageInitial extends ImageState {}
final class LoadingImageState extends ImageState{}
final class ErrorImageState extends ImageState{}
final class LoadedImageState extends ImageState{
  final ImageModel image;

  LoadedImageState({required this.image});
  
}
