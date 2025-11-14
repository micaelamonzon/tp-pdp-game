import objetos.*

class Visual {
    var property image 
    var property position = game.origin() 

    method teChocoElCubo() {
    // no hace nada, porque los Visuales del fondo no afectan el juego
}

}

const pantallaInicial = new Visual (
    image = "pantallaInicioT.png",
    position = game.at(0,0)
)

const fondoDelJuego = new Visual (
    image = "fondo1.png",
    position = game.at(0,0)
)

const fondoPerder = new Visual (
    image = "fondoFinall.png",
    position = game.at(0,0)
)

const fondo2 = new Visual (
    image = "fondoNuevo2.png",
    position = game.at(0,0)
)