import 'package:supabase_flutter/supabase_flutter.dart';

class Note {
  int? id;
  String content;
  String? userId;

  Note({
    this.id, required this.content,this.userId,});

  factory Note.fromMap(Map<String,dynamic> map){
    return Note(
      id: map['id'] as int,
      content: map['content'] as String,
      userId: map['user_id'] as String?,
    );
  }

  Map<String,dynamic> toMap(){
    return{
      'content': content,
      'user_id':Supabase.instance.client.auth.currentUser?.id,
    };
  }

}