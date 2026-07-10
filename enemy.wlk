import wollok.game.*
import player.*
import levels.*
import objetos.ObjetoImportante

class Enemy inherits ObjetoImportante {
    method initialize() {
      image = "enemigo-arriba.png"
    }

    override method interactuar() {}

    method esPlayer() = false //lo agrego para facilitarme cuando pierda el jugador

    //antes de moverse se fija donde se encuentra el jugador
    method findPlayer(){

        if(position.x() < player.position().x() and not admNiveles.nivelActual().bloques().any{ posicion => position.right(1) == posicion }){
            self.mover(position.right(1), "derecha")
        }else if(position.x() > player.position().x() and not admNiveles.nivelActual().bloques().any{ posicion => position.left(1) == posicion }){
            self.mover(position.left(1), "izquierda")
        }else if(position.y() > player.position().y() and not admNiveles.nivelActual().bloques().any{ posicion => position.down(1) == posicion }){
            self.mover(position.down(1), "abajo")
        }else if(position.y() < player.position().y() and not admNiveles.nivelActual().bloques().any{ posicion => position.up(1) == posicion }){
            self.mover(position.up(1), "arriba")
        }
    }


    method hayPuerta(nuevaPosicion) = !admNiveles.nivelActual().sePuedeMover(nuevaPosicion)

    method mover(nuevaPosicion, direccion){
        if (!(admNiveles.hayPared(nuevaPosicion) or self.hayPuerta(nuevaPosicion))){ //si no choca con pared ni puerta
            self.position(nuevaPosicion)
        }

        self.image("enemigo-" + direccion + ".png")
    }
}

