bool emailValidation(String email) {
  return RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  ).hasMatch(email);
}

bool passwordValidation(String text){
  if(text.length > 8 ){
    return false;
  }
  return true;
}
