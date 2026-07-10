import levels.*
import objetos.*

object player {
    var property position = new Position(x = 1, y = 1)

    var property image = "jugador-derecha.png"

    method nivelActual() = admNiveles.nivelActual()

    var property llaves = 0

    var property gameOver = false 

    var property vidas = 3

    method tieneLlave() = llaves == admNiveles.nivelActual().llaves().size()
    method esPlayer() = true 

    method mover(nuevaPosicion, direccion) {
      if(!gameOver) {
        if(self.nivelActual().sePaso(nuevaPosicion)) { //si termina el nivel
          admNiveles.pasarNivel()
        } else if (!admNiveles.hayPared(nuevaPosicion) and self.nivelActual().sePuedeMover(nuevaPosicion)) { //si no choca con pared y se puede mover dependiendo del nivel
          self.position(nuevaPosicion)
        }
      }        
      
      image = "jugador-" + direccion + ".png"
    }
    
    method recogerLlave() { llaves += 1 }

    method abrirPuerta() { llaves -= 1 }

    method posicionesInteractuables() = [position, position.right(1), position.up(1), position.left(1), position.down(1)]  

    method objetosAlrededor() = self.posicionesInteractuables().flatMap({posicion => game.getObjectsIn(posicion)}) 

    method ejecutoInterracionConObjeto(objetos) {
      if(!objetos.isEmpty()) {
        objetos.forEach({objeto => objeto.interactuar()})
      }
    }

    method interactuarConObjeto() {
      const objetosAlrededor = self.objetosAlrededor()
      objetosAlrededor.remove(self)

      self.ejecutoInterracionConObjeto(objetosAlrededor)
    }

    method perdiste() {
      game.addVisual(cartelPerdiste)
      gameOver = true
    }
}