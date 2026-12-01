abstract class Animal {}

abstract class Mamifero extends Animal {}

abstract class Ave extends Animal {}

abstract class Pez extends Animal {}

// Definicion de Acciones

// ojo me daba error ya q lo habia declarado con clase abstracta pero segun ya no se puede
/*A partir de Dart 3.0, las clases normales o abstractas ya no se pueden usar directamente 
con la palabra clave with a menos que se declaren explícitamente como mixin (o mixin class).*/
mixin Volador {
  void volar() => print('Estoy Volando Tio');
}

mixin class Caminador {
  void caminar() => print('Estoy Caminando Tio');
}

mixin class Nadador {
  void nadar() => print('Estoy Nadando Tio');
}

// Creando animales con acciones
class Delfin extends Mamifero with Nadador {}

class Murcielago extends Mamifero with Volador, Caminador {}

class Gato extends Mamifero with Caminador {}

class Paloma extends Ave with Caminador, Volador {}

class Pato extends Ave with Caminador, Volador, Nadador {}

class Tiburon extends Pez with Nadador {}

class PezVolador extends Pez with Nadador, Volador {}

void main() {
  print('Acciones del Delfin');
  final flipper = Delfin();
  flipper.nadar();

  print("==============================");

  print("Acciones del Pato");
  final donald = Pato();
  donald.volar();
  donald.caminar();
  donald.nadar();

  // Nota: En este caso sigue lo mism para cada uno de los mixis creados anteriormente
}