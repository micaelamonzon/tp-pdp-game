# Wollok Game 🎮
 
Trabajo Práctico Integrador Grupal de la cátedra **Paradigmas de Programación** (UTN FRBA, 2025). Juego estilo **Geometry Dash** construido con **Wollok Game**, aplicando buenas prácticas de programación orientada a objetos.
 
## Stack
 
Wollok.

# Funcionamiento del juego.
El objetivo del juego es juntar la mayor cantidad de puntos juntando monedas y esquivando obstaculos. Está dividido en dos niveles; el primero termina una vez que el objecto cubo consume el portal y el juego completo se invierte. Cuando el objeto choca contra cualquiera de los obstaculos, el juego termina.

## Controles.
P Para comenzar el Juego.
Space para saltar.

# Teoría y Diagrama de Clases.
En nuestro código fuimos aplicando diferentes conceptos del paradigma orientado a objectos, tales como la herencia, polimorfismo, abstraccion y los objectos. Además, también utilizamos los generadores. Estos diversos temas teóricos se pueden ver reflejados tanto en el código como en el Diagrama.

La Herencia fue utilizada, fundamentalmente, en la clase Obstaculo, a tráves de la cual construimos aquellos obstaculos que utilizamos para distintas cosas en el juego, tales como la Moneda, el Triangulo, el Portal o las Botas. Debido a que utilizamos las clases, todas esas subclases heredan los atributos comunes, position e imagen, y los metodos compartidos, que se van redefiniendo según su propio comportamiento con la utilizacion del override. Fueron definidos como clases ya que necesitamos crear múltiples de ellos, porque cada uno posee su propio estado interno. Sin embargo, la Herencia también puede verse en los Generadores.

En los Generadores podemos observar la utilización del polimorfismo; en cada una de sus subclases se redefine el metodo generar() para crear un objeto distinto, manteniendo la interfaz común. Se los definio como objetos ya que son únicos y sin un estado propio cambiante. 

Por otro lado, también se puede ver la apliación de abstracción en el hecho de que separamos las responsabilidades en diferentes partes. Los Generadores se encargan de crear objetos en nuestro escenario, los Obstaculos de interaccionar con ellos, el objeto Cubo representa al propio jugador y el juegoDeCubo coordina el juego en general. 
<img width="3163" height="1605" alt="WOLLOKGAME_Entrega2 drawio" src="https://github.com/user-attachments/assets/0c0bb9b8-9c87-4245-8c10-66def2aff7a4" />


