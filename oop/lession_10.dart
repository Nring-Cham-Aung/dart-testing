


Future<String> fetchData()async{
  return await Future.delayed(Duration(seconds: 1), ()=>'Got water');
}

Future<dynamic> plugIn (){
  return Future.delayed(Duration(milliseconds: 1200), ()=> 'Connected');
}

Future<String> taking (String thing){
  return Future.delayed(Duration(milliseconds: 900), (){
    throw Error();
    // return 'Abc';
  });
}

class Sum{
  int _result = 0;
  Sum(int a, int b){
    _result = a + b;
  }
  void then(Function(int) onValue){
    onValue(_result);
  }
}


void main ()async{
  // taking('something').then((v){
  //   print(v);
  // }).catchError((e){
  //   print('Error found');
  // });

  // Sum(5, 9).then((v){
  //   print('result : $v');
  // });

  try {
    final st = DateTime.now();
    print('Started at $st');
    String v = await fetchData();
    String s = await taking('soap');
    String e = await plugIn();

    print('Washing motocircle with [$v, $s, $e]');

    final et = DateTime.now();
    final d = et.difference(st);
    print('Finished at $et');
    print('Work done ${d.inMilliseconds/1000}');
  } catch (e) {
    print('Something went wrong! -> ${e}');
  }
  
}