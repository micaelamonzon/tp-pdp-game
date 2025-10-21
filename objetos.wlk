object cubo {
 
 	var position = game.at(2,2)
 	var saltando = false
 	var saltoRestante = 0

 	const sueloOriginal = 2
 	const alturaSalto = 10
 	
 	method image() = "cubo.png"
 	method chocar() = game.removeVisual(self)
 	
 	method enElPiso() = position.y() == sueloOriginal
    method position() = position
  	
	method moverA(p) {
		position = p
	}

 	method iniciarSalto (){
 	 	if(!saltando && self.enElPiso()){
 	 	 	saltando = true
 	 	 	saltoRestante = alturaSalto
 	 	}
 	}

 	method actualizar() {
		if (saltando) {
			if (saltoRestante > 0) {
				self.moverA(position.up(1))
				saltoRestante = saltoRestante - 1
			}
			else if (!self.enElPiso()) {
				self.moverA(position.down(1))
			}
			else {
				saltando = false
			}
		}
		else if (!self.enElPiso()) {
			self.moverA(position.down(1))
		}
 	}
}

class Pincho {
 
 	var position = game.at(40,2)
	method position() = position
  
  	method moverA(p) {
		position = p
	}
 	method image() = "pincho.png"

 	method actualizar() {
 	 	self.moverA(position.left(1))
 	 	if (position.x() < 0) {
 			self.moverA(game.at(game.width(), position.y()))
 		}
 	}
	method destruir()= game.removeVisual(self)
}

class Bloque{
	
	var position = game.at(32, 2)
	const property ancho = 5
	const property altura = 5


	method position() = position
	
	method image() = "bloque.png"
	
	method actualizar() {
 	 	position = position.left(1)
 	 	if (position.x() < 0) {
 	 	 	position = game.at(game.width(), position.y())
 	 	}
 	}
	method destruir()= game.removeVisual(self)

	method ocupaPos(pos) {
		const xPos = pos.x()
 	 	const yPos = pos.y()

		const xBloque = position.x()
 	 	const yBloque = position.y()
		
		const enRangoX = xPos >= xBloque - ancho && xPos < xBloque + ancho
		const enRangoY = yPos >= yBloque - altura && yPos < yBloque + altura

		return enRangoX && enRangoY
	}
}