import visuales.*
	object paleta {
	const property amarillo = "FFFF00FF"
	const property blanco = "FFFFFFFF"
	}

	class Aviso{
	method position() = game.at(22,16)
	method text()
	method textColor() = paleta.blanco()
	}

	object puntos{
	method position() = game.at(2,17)
	method text() = "PUNTUACION: " + cubo.puntos().toString()
	method textColor() = paleta.amarillo()
	}

	object juegoDeCubo {
		var escenarioActual = self
		
		
		method escenarioActual() = pantallaInicial
		method iniciar() {
			const musiquita = game.sound("musica.mp3")
			game.width(45)
    		game.height(20)
			game.addVisual(pantallaInicial)
			keyboard.p().onPressDo({self.cambiarEscenario(fondoDelJuego)})
			musiquita.shouldLoop(true)
			//musiquita.volume(0.1)
			game.schedule(500, {musiquita.play()})
			keyboard.m().onPressDo({musiquita.pause()})
		}
		method clearGame() {
		game.allVisuals().forEach({visual => game.removeVisual(visual)})
	}
		method cambiarEscenario(nuevoFondo){
			escenarioActual = nuevoFondo
			self.clearGame()               
			game.addVisual(nuevoFondo)
			game.addVisual(cubo)
			game.addVisual(puntos)
			game.onTick(1000, "aparecerObjeto", { self.seleccionarYGenerar() })
			keyboard.space().onPressDo({ cubo.saltar() })
			game.whenCollideDo(cubo, { elemento => elemento.teChocoElCubo() })
		}
		method seleccionarYGenerar() {
        cubo.estado().generadores().anyOne().generar() 
    }
	}

	object normal {
	method puntosRestados(n) = n
	method puntosSumados(n) = n
	method terminarJuego() {
		cubo.detenerJuego()
	}
	method generadores() = [generadorDeMonedas, generadorDeTriangulos,generadorDeBloques,generadorPortal,generadorDeEstrellas]

	method salto() {
		if (cubo.position() == game.origin()) cubo.hacerSalto()
	}
	
	}


	object invertido {
	method puntosRestados(n) = n
	method puntosSumados(n) = n
	method generadores() = [generadorDeMonedas, generadorDeBloques, generadorDeEstrellas,generadorBotas,generadorJetpack,generadorDeTriangulos]
	method terminarJuego() {
		cubo.detenerJuego()
	}

	method salto() {
	if (cubo.position().y() == 16) cubo.hacerSaltoInvertido()
	}
	}

	object cubo {
	var property position = game.origin()
	var property image = "cubo1.png"
	var property puntos = 0
	var property estado = normal
	var property escudo = false
	var property alturaSalto = 4
	var property delaySalto = 600

	method saltar() {
		estado.salto()
	}

	method hacerSalto() {
	if (estado == normal) {
		self.subir()
		game.schedule(delaySalto, { self.bajar() })
	} else {
		self.bajar()
		game.schedule(delaySalto, { self.subir() })
	}
	}

	method hacerSaltoInvertido() {
    self.subir()
    game.schedule(delaySalto, { self.bajar() })
	}

	method subir() {
	if (estado == normal) {
		position = position.up(alturaSalto)
	} else {
		position = position.down(alturaSalto)
	}
	}

	method bajar() {
	if (estado == normal) {
		position = game.origin()
	} else {
		position = game.at(position.x(), 16)
	}
	}

	

	method sumarPtos(n) {
		puntos += estado.puntosSumados(n)
	}

	method restarPtos(n) {
		puntos -= estado.puntosRestados(n)
		if (self.puntos() < 0)
			self.perder()
	}

	method perder() {
		estado.terminarJuego()
	}

	method detenerJuego() {
		game.stop()
		juegoDeCubo.clearGame()
		game.addVisual(fondoPerder)

		puntosFinal.actualizarPuntos(puntos)
		game.addVisual(puntosFinal)
	}

	method invertirMundo() {
		juegoDeCubo.cambiarEscenario(fondo2)
		estado = invertido
		position = game.at(position.x(), 16)

		game.allVisuals().forEach({ visual =>
        if (visual.image() == "triangulo1.png") {visual.image("trianguloinvertido.png")}})
	}

	method tieneEscudo() = escudo
	method activarEscudo() { escudo = true }
	method gastarEscudo() { escudo = false }

	method mejorarSalto() {
		alturaSalto = 8
		game.schedule(6000,{self.devolverSalto()})
	}

	method devolverSalto(){
		alturaSalto = 4
	}

	method mejorarDelaySalto(){
		delaySalto = 1200
		game.schedule(10000,{self.devolverDelaySalto()})
	}

	method devolverDelaySalto() {
	  delaySalto = 600
	}
}

object puntosFinal {
    var puntosFinales = 0

    method position() = game.at(15,10)
    method text() = "PUNTAJE FINAL: " + puntosFinales.toString()
    method textColor() = paleta.blanco()

    method actualizarPuntos(n) {
        puntosFinales = n
    }
}


	class Generador {
	method generar()
	method apareceYMovete(nuevoObstaculo) {
		game.addVisual(nuevoObstaculo)
		game.onTick(120, "desplazamiento", { nuevoObstaculo.desplazate() })
	}
	}
	object generadorDeMonedas inherits Generador{
	override method generar() {
		self.apareceYMovete(new Moneda(image = "moneda1.png"))
	}
	}

	object generadorDeTriangulos inherits Generador {
    override method generar() {
        if (cubo.estado() == invertido)
            self.apareceYMovete(new Triangulo(image = "trianguloinvertido.png"))
        else
            self.apareceYMovete(new Triangulo(image = "triangulo1.png"))
    }
	}

	object generadorDeBloques inherits Generador{
	override method generar() {
		self.apareceYMovete(new Bloque(image = "bloque1.png"))
	}
	}


	class Obstaculo {
	var property position = game.at(game.width()-1, self.posY())
	var property image
	const valores = [0, 4]
	
	method posY() {
		if (cubo.estado() == invertido) return 16
		else return valores.anyOne()
	}
	
	method teChocoElCubo()
	method desplazate() {
		position = position.left(2)
	}
	}



	class Moneda inherits Obstaculo {
    override method posY() {
        if (cubo.estado() == invertido) 
            return 12  
        else 
            return 4
    }
    
    override method teChocoElCubo() {
        cubo.sumarPtos(5)
        game.sound("cuboCoin.mp3").play()
    }
	}



	class Triangulo inherits Obstaculo {
	override method posY() {
		if (cubo.estado() == invertido) return 16
		else return 0
	}

	override method teChocoElCubo() {
		cubo.restarPtos(5)
		game.sound("musicatriangulo.mp3").play()
	}
	}


	class Bloque inherits Obstaculo {
	override method posY() {
		if (cubo.estado() == invertido) return 16
		else return 0
	}

	override method teChocoElCubo() {
		 if (cubo.tieneEscudo()) cubo.gastarEscudo() else cubo.perder()
	}
	}


	class Estrella inherits Obstaculo {
	override method posY() {
		if (cubo.estado() == invertido) return 12 else return 4
	}
	override method teChocoElCubo() {
		cubo.activarEscudo()
		game.sound("powerup.mp3").play()
	}
	}

	object generadorDeEstrellas inherits Generador {
	override method generar() {
		if ([true, false, false, false, false].anyOne()) {
		self.apareceYMovete(new Estrella(image = "estrella.png"))
		}
	}
	}

	class Botas inherits Obstaculo {
	override method posY() {
		if (cubo.estado() == invertido) return 12 else return 4
	}
	override method teChocoElCubo() {
		cubo.mejorarSalto()
		game.sound("powerup.mp3").play()
	}
	}

	class Jetpack inherits Obstaculo {
	override method posY() {
		if (cubo.estado() == invertido) return 12 else return 4
	}
	override method teChocoElCubo() {
		cubo.mejorarDelaySalto()
		game.sound("powerup.mp3").play()
	}
	}

	class Portal inherits Obstaculo {
	override method posY() {
		if (cubo.estado() == invertido) return 12 else return 4
	}
	override method teChocoElCubo() {
		cubo.invertirMundo()                        
  		game.sound("powerup.mp3").play()        
	}
	method destruir() {
        game.removeVisual(self)
    }
	}
	
		object generadorBotas inherits Generador {
	var property puntosNecesariosBotas = 10
	method puedeAparecerBotas() = cubo.puntos() > puntosNecesariosBotas
	method aumentarPuntosBotas() {
    	puntosNecesariosBotas += 20
    }
	override method generar() {
		if (self.puedeAparecerBotas()) {
		self.aumentarPuntosBotas()	
		self.apareceYMovete(new Botas(image = "botas.png"))
		}
	}
	}
	object generadorJetpack inherits Generador {
	var property puntosNecesariosJetpack = 0
	method puedeAparecerJetpack() = cubo.puntos() > puntosNecesariosJetpack 
	method aumentarPuntosJetpack() {
        puntosNecesariosJetpack += 30
    }
	override method generar() {
		if (self.puedeAparecerJetpack()) {
		self.aumentarPuntosJetpack()	
		self.apareceYMovete(new Jetpack(image = "jetpack.png"))
		}
	}
	}

	object generadorPortal inherits Generador {
	var property puntosNecesariosPortal = 30
	method puedeAparecerPortal() = cubo.puntos() > puntosNecesariosPortal
	override method generar() {
		if (self.puedeAparecerPortal()) {	
		self.apareceYMovete(new Portal(image = "portal.png"))
		}
	}
	}


	/* 
	commit una sola manera de llegar al nivel 2
	if (puntos >= 100 && estado != invertido) {
			juegoDeCubo.cambiarEscenario(fondo2)
			self.invertirMundo()
		}



	commit aniadir fondo 
	object juegoDeCubo {
		var escenarioActual = self
		
		method escenarioActual() = escenarioActual
		method iniciar() {
			game.width(45)
    		game.height(20)
			game.addVisual(pantallaInicial)
			keyboard.p().onPressDo({self.cambiarEscenario(self)})
		}
		method clearGame() {
		game.allVisuals().forEach({visual => game.removeVisual(visual)})
	}
		method cambiarEscenario(menu){
			escenarioActual = menu
			self.clearGame()               
			game.addVisual(fondoDelJuego)
			game.addVisual(cubo)
			game.addVisual(puntos)
			game.onTick(1000, "aparecerObjeto", { self.seleccionarYGenerar() })
			keyboard.space().onPressDo({ cubo.saltar() })
			game.whenCollideDo(cubo, { elemento => elemento.teChocoElCubo() })
		}
		method seleccionarYGenerar() {
        cubo.estado().generadores().anyOne().generar() 
    }
	}





	commit correccion botas etc 

		object controlPowerUp {
    var property puntosNecesariosBotas = 10
    var property puntosNecesariosJetpack = 0
    var property puntosNecesariosPortal = 30

	method puedeAparecerBotas() = cubo.puntos() > puntosNecesariosBotas 
	method puedeAparecerJetpack() = cubo.puntos() > puntosNecesariosJetpack 
    
	method aumentarPuntosBotas() {
        puntosNecesariosBotas += 20
    }
	method aumentarPuntosJetpack() {
        puntosNecesariosJetpack += 30
    }

	method puedeAparecerPortal() = cubo.puntos() > puntosNecesariosPortal 
}
	object generadorBotas inherits Generador {
	override method generar() {
		if (controlPowerUp.puedeAparecerBotas()) {
		controlPowerUp.aumentarPuntosBotas()	
		self.apareceYMovete(new Botas(image = "botas.png"))
		}
	}
	}
	object generadorJetpack inherits Generador {
	override method generar() {
		if (controlPowerUp.puedeAparecerJetpack()) {
		controlPowerUp.aumentarPuntosJetpack()	
		self.apareceYMovete(new Jetpack(image = "jetpack.png"))
		}
	}
	}

	object generadorPortal inherits Generador {
	override method generar() {
		if (controlPowerUp.puedeAparecerPortal()) {	
		self.apareceYMovete(new Portal(image = "portal.png"))
		}
	}
	}
	
	
	
	
	
	
	
	
	preguntar mañana

	object fondo {
  var property image = "fondo1.png"
  method position() = game.at(0,0)

  method nivel1() { image = "fondo1.png" }
  method cambiar() {
    if (image == "fondo1.png") image = "fondoNivel2.png"
    else image = "fondo1.png"
 	 }
	}

	// cambiar escenario
	self.clearGame()
	fondo.nivel1()
	game.addVisual(fondo)  
	game.addVisual(cubo)
	game.addVisual(puntos)

	// en portal
	override method teChocoElCubo() {
		cubo.invertirMundo()
		fondo.cambiar()
		game.sound("powerup.mp3").play()
		self.destruir() 
	  }


	*/


/*

object juegoDeCubo {
	method iniciar() {
		game.width(45)
		game.height(20)
		game.addVisual(cubo)
		game.addVisual(puntos)
		game.boardGround("fondo1.png")
		game.onTick(1000, "aparecerObjeto", { generadores.anyOne().generar() })
		keyboard.space().onPressDo({ cubo.saltar() })
		game.whenCollideDo(cubo, { elemento => elemento.teChocoElCubo() })
	}
	}


object cubo {
 
 	var position = game.at(2,2)
 	var saltando = false
	var bloqueDebajo = false
	var vivo = true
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
	
	method chocar() {
		game.removeVisual(self) 
		vivo = false
		}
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
	vivo = true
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
 
 	var position = game.at(100,2)
		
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

	method actualizar(){self.moverA(position.left(velocidad))}
}

class Bloque{
	
	var position = game.at(80, 2)
	const property ancho = 5
	const property altura = 5

	method image()    = "bloque.png"
	method position() = position
	method moverA(p)  { position = p }
	method destruir() = game.removeVisual(self)
	
	var velocidad = 2
	method setVelocidad(v) { velocidad = v }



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
	method actualizar(){self.moverA(position.left(velocidad))}
}
*/


	




