class AddUser{
  String? authId;
  String? email;
  String? fullName;

  AddUser({
    this.authId,
    this.email,
    this.fullName,
});

  AddUser.fromFireStore(Map<String,dynamic>? data):this(
    authId: data?['authId'],
    email: data?['email'],
    fullName: data?['fullName'],
  );
  Map<String,dynamic> toFireStore(){
    return {
      'authId':authId,
      'email':email,
      'fullName':fullName,
    };
  }
  }