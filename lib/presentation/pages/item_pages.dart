import 'package:cart_project/presentation/item/item_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPages extends StatelessWidget {
   ItemPages({super.key});

  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Items'),
      ),
      body: BlocConsumer<ItemBloc , ItemState>(listener: (context , state) {
        if(state is ItemLoaded) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Total Item: ${state.items.length}'),),);
        } else if (state is ItemError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      } , builder: (context, state) {
        if (state is ItemLoading) {
          return Center(child: CircularProgressIndicator(),);
        } if (state is ItemLoaded) {
          return Column(
            children: [
              Row(
                children: [
                  Expanded(child: TextField(
                    controller: _controller
                  ))
                ],
              ),
              ElevatedButton(onPressed: () {
                final name = _controller.text.trim();
                if (name.isNotEmpty) {
                  context.read<ItemBloc>().add(AddItemEvent(name));
                  _controller.clear();
                }
              }, child: Text('Add')),

              Divider(height: 10,),

              Expanded(child: ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (context,index) {
                  final item = state.items[index];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('ID : ${item.id}'),
                    trailing: IconButton(onPressed: () {
                      context.read<ItemBloc>().add(RemoveItemEvent(item.id));
                    }, icon: Icon(Icons.delete)),
                  );
                },
              ))
            ],
          );
        }

        return Center(child: Text('Press Button to load'),);
      },),
    );
  }
}