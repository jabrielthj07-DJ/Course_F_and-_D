void main() {
  print('Inicio del programa');

  httpGet('https://DJDA-Cursos_and_Information')
      .then((value) {
        print(value);
      })
      .catchError((error) {
        // Nota: Usamos el Catch para evitar los errores de codigo y mostrarlo mas intuitivo
        print('error: $error');
      });

  print('Fin del programa');
}

Future<String> httpGet(String url) {
  return Future.delayed(const Duration(seconds: 7), () {
    //throw 'Error en la Aplicacion';
    return 'Respuesta de la peticion HTTP';
  });
}
