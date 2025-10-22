object cubo {
 
 	var position = game.at(2,2)
 	var saltando = false
	var bloqueDebajo = false
 	var saltoRestante = 0
	

 	const sueloOriginal = 2
 	const alturaSalto = 15
 	
	const velocidadSubida = 1 
  	const velocidadBajada = 1    
 	
 	method image() = "cubo.png"
  	method position() = position
  	method enElPiso() = position.y() == sueloOriginal || bloqueDebajo
  	method moverA(p)  { position = p }
  	method estaSaltando() = saltando
	method chocar() = game.removeVisual(self)
	
	method valido() {
        bloqueDebajo = true
    }
    method noValido()
    {
        bloqueDebajo = false
	}
	
	method resetear(posInicial) {
    position = posInicial
    saltando = false
    saltoRestante = 0
  }

	method iniciarSalto() {
		if (!saltando && self.enElPiso()) {
		saltando = true
		saltoRestante = alturaSalto
		}
	}


 	method actualizar() {
		if (saltando) {
			if (saltoRestante > 0) {
				var paso = velocidadSubida
				if (paso > saltoRestante) { paso = saltoRestante } 
				self.moverA(position.up(paso))
				saltoRestante = saltoRestante - paso
			}
			else if (!self.enElPiso()) {
				var nuevaPos = position.down(velocidadBajada)
				if (nuevaPos.y() < sueloOriginal) {
          		nuevaPos = game.at(position.x(), sueloOriginal)
          		saltando = false
        }
				self.moverA(nuevaPos)
			}
			else {
				saltando = false
			}
		}

		else if (!self.enElPiso()) {
      	var nuevaPos2 = position.down(velocidadBajada)
      	if (nuevaPos2.y() < sueloOriginal) {
        nuevaPos2 = game.at(position.x(), sueloOriginal)
      	}
      	self.moverA(nuevaPos2)
		}
 	}
}

class Pincho {
 
 	var position = game.at(80,2)
		
	method image()    = "triangulo.png"
	method position() = position
	method moverA(p)  { position = p }
	method destruir() = game.removeVisual(self)

	const property ancho = 2
  	const property altura = 2
	
  	method ocupaPos(pos) {
    const x = pos.x()
    const y = pos.y()
    const xb = position.x()
    const yb = position.y()
    const enX = x >= xb - ancho && x < xb + ancho
    const enY = y >= yb - altura && y < yb + altura
    return enX && enY
  }

 	var velocidad = 2
	method setVelocidad(v) { velocidad = v }

	method actualizar() {
  	self.moverA(position.left(velocidad))
  	if (position.x() < -4) self.moverA(game.at(game.width(), position.y()))
	}
}

class Bloque{
	
	var position = game.at(120, 2)
	const property ancho = 5
	const property altura = 5

	method image()    = "bloque.png"
	method position() = position
	method moverA(p)  { position = p }
	method destruir() = game.removeVisual(self)
	
	var velocidad = 2
	method setVelocidad(v) { velocidad = v }

	method actualizar() {
  	self.moverA(position.left(velocidad))
  	if (position.x() < -4) self.moverA(game.at(game.width(), position.y()))
	}

	method ocupaPos(pos) {
		const xPos = pos.x()
 	 	const yPos = pos.y()

		const xBloque = position.x()
 	 	const yBloque = position.y()
		
		const enRangoX = xPos >= xBloque - ancho && xPos < xBloque + ancho
		const enRangoY = yPos >= yBloque - altura && yPos < yBloque + altura

		return enRangoX && enRangoY
	}
	method esSuperficie(pos) {
        const xPos = pos.x()
        const yPos = pos.y()


        const xBloque = position.x()
        const yBloque = position.y()


        const enRangoX = xPos >= xBloque - ancho - 2 && xPos < xBloque + ancho + 4
        const enSuperficieY = yPos == yBloque + altura + 2
        return enRangoX && enSuperficieY    
        }
}