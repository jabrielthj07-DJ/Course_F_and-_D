// Nota: Es super mejor trabajar con esta forma,ya que es un poco mas optimizado el cdigo
// ademas de entenderse facil y rapido.

void main() async {
  print('Inicio del programa');

  try {
    final value = await httpGet('https://DJDA-Cursos_and_Information');
    print(value);
  } catch (error) {
    print('Tenemos un error: $error');
  }

  print('Fin del programa');
}

Future<String> httpGet(String url) async {
  await Future.delayed(const Duration(seconds: 3));

  throw 'Error en la peticion'; // si solo lo dejo asi sin el trycatch es un error no controlado
  //return 'Respuesta de la peticion HTTP';
}
