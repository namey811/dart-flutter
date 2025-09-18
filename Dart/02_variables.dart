void main() {

  final String var1;
  const String var2 = "Valor Variable Constante";

var1="Valor Variable Final";
print("Imprimiendo la variable Final: $var1");

// No se puede reasignar un valor a una variable constante
//var2="Hola Mundo constante";
print("Intentando imprimir una variable constante:  $var2");


  final String pokemon = 'Ditto';
  final int hp = 100;
  final bool isAlive = true;
  final List<String> abilities = ['impostor'];
  final sprites = <String>['ditto/front.png', 'ditto/back.png'];

// dynamic == null, es un tipo de datos estilo comodin no es recomendable usarlo
  dynamic errorMessage = 'Hola';
  errorMessage = true;
  errorMessage = [1, 2, 3, 4, 5, 6];
  errorMessage = {1, 2, 3, 4, 5, 6};
  errorMessage = () => true;
  errorMessage = null;

  print("""
  $pokemon
  $hp
  $isAlive
  $abilities
  $sprites
  $errorMessage
  """);
}
