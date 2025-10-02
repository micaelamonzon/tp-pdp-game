object cubo {
  
  var property position = game.at(2,2)
  var property saltando = false
  var property saltoRestante = 0

  const suelo = 2
  const alturaSalto = 10
  const delay = 200
  
  method image() = "cubo.png"
  method chocar() = game.removeVisual(self)
  
  method enElPiso() = position.y() == suelo

  method iniciarSalto (){
    if(!saltando && self.enElPiso()){
      saltando = true
      saltoRestante = alturaSalto
      game.schedule(delay,{self.saltar()})
    }
  }

  method saltar(){
    if(saltoRestante > 0)
    {
      position = position.up(1)
      saltoRestante = saltoRestante - 1
      game.schedule(delay, {self.saltar()})
    }
    else{
      game.schedule(delay,{self.bajar()})
    }
  }
  method bajar(){
    if(position.y() > suelo)
    {
      position = position.down(1)
      game.schedule(delay,{self.bajar()})
    }
    else
    {
      saltando = false
    }
  }
}

object pincho {
  
  var property position = game.at(40,2)
  const delay = 200

  method image() = "pincho.png"

  method moverIzquierda() {
    position = position.left(1)
    if(position.x() <0 )
    {
      position = game.at(game.width(), position.y())
    }
    game.schedule(delay,{self.moverIzquierda()})
  }
}

