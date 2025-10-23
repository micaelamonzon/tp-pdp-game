

## example

Nuestra idea es realizar un juego estilo GEOMETRY DASH

![WOLLOKGAME_Entrega2 (1)](https://github.com/user-attachments/assets/3bb5c64f-ba02-4c27-b06c-09ede2230c17)

Hicimos un Diagrama de Clases en el cual demostramos algunos de los conceptos del paradigma de objetos utilizado en nuestro juego.
Por ejemplo, tenemos la interfaz Visual, que define los métodos image() y position(), un comportamiento común entre los elementos visuales del juego. Podemos observar como el objeto Cubo y las Clases Bloque y Pincho implementan esta interfaz, lo cual muestra un Polimorfismo entre ellos y el game, que los utiliza indistintamente sin importar cómo funcionan internamente. 
Por otro lado, también podemos ver el concepto de Abstracción, debido a que el Visual sólo declara los métodos generales del objeto y las clases, es decir, qué hacen, sin preocuparse del cómo. 
