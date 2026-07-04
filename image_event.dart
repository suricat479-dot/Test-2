part of 'image_bloc.dart';

@immutable
sealed class ImageEvent {}
final class LoadImageEvent extends ImageEvent{}
