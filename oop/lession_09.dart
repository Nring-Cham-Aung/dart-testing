
abstract class Flyer {
  void go ();

  void fly ();
}

abstract class Trip {
  void start();
}


class Bird implements Flyer, Trip {
  @override
  void go() {
    print('Bird is walking....!');
  }

  @override
  void fly() {
    print('Bird is flying....!');
  }

  @override
  void start() {
    print('Start form Mrauk Oo');
  }
}

class Car extends Trip {
  @override
  void start() {
    print('Start from Rangoon....');
  }

}

class Airplane implements Flyer, Trip {
  @override
  void fly() {
    print('Airplane is flying....!');
  }

  @override
  void go() {
    print('Airplane is runing....!');
  }

  @override
  void start() {
    print('Start from Singapore');
  }

}


void main (){
  final bird = Bird();

  final airplane = Airplane();


  bird.go();
  bird.fly();
  bird.start();

  print('----------------');

  airplane.go();
  airplane.fly();
  airplane.start();

  final car = Car();
  print('----------------');
  car.start();
}