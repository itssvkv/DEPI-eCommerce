void main(List<String> args) async {
 
  print('hello world');
  
}

Future<String> fetchSomeData() => Future.delayed(
      Duration(seconds: 2),
      () => "Data",
    );
