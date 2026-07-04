import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:month_4/Test%202/bloc/image_bloc.dart';

class ImagePage extends StatefulWidget {
  const ImagePage({super.key});

  @override
  State<ImagePage> createState() => _ImagePageState();
}



class _ImagePageState extends State<ImagePage> {
  ImageBloc _bloc = ImageBloc();
  @override
  void initState() {
    _bloc.add(LoadImageEvent());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<ImageBloc, ImageState>(
          bloc: _bloc,
          builder: (context, state) {
            if (state is LoadedImageState){
            return Image.network(state.image.url);}
            if (state is ErrorImageState){
              return Text('ERROR YOU STUPID FOOL' , style: TextStyle(fontSize: 50, color: const Color.fromARGB(255, 100, 7, 0)),);
            } return CircularProgressIndicator();
          },
        ),
      ),
    );
  }
}
