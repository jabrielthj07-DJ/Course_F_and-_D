void main() {
  numberRecorrido().listen((value) {
    print("Probando Stream: $value ");
  });
}

// es como las separaciones de los videos de yputube por secciones. ojo: pa que sirvan los streams, tienen que tener algo que los escuche... osea Listen
Stream numberRecorrido() {
  return Stream.periodic(const Duration(seconds: 2), (value) {
    return value;
  }).take(5); //Es como decir solo has tantos registros y luego cierrate
}
