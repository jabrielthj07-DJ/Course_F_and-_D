void main() async {
  print('Inicio del programa');

  try {
    final value = await httpGet('https://DJDA-Cursos_and_Information');
    print('exito: $value');
  } on Exception {
    // se ejecuta cuando hay una exception como la que tenems en el httpGet abajo cuando no se ejecuta el catch aajo
    print('tenemos una exception ');
  } catch (error) {
    print('opps hubo un pinche error: $error');
  } finally {
    // es el: 'Finalmente quiero que pase...'
    print('Fin del Try Catch');
  }

  print('Fin del programa');
}

Future<String> httpGet(String url) async {
  await Future.delayed(const Duration(seconds: 3));

  //throw Exception('No hay parametros en la url');

  throw 'Error en la peticion'; // si solo lo dejo asi sin el trycatch es un error no controlado
  //return 'Respuesta de la peticion HTTP';
}
