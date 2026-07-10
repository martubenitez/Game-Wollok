import wollok.game.*
import levels.*
import player.*

class ObjetoImportante {
    var property position
    var property image
    method interactuar()  
}

class Door inherits ObjetoImportante (image = "puerta.png") {
    override method interactuar(){
        if (player.tieneLlave()) {
            admNiveles.abrirPuerta(self.position())
            game.removeVisual(self)
            player.abrirPuerta()
        }
    }
}

class Block inherits ObjetoImportante (image = "bloque.png") {
    override method interactuar() = ""
}

class GameKey inherits ObjetoImportante (image = "llave.png") {
    override method interactuar() {
        if(self.position() == player.position()) {
            game.removeVisual(self)
            player.recogerLlave()
        }
    }
}

const cartelPerdiste = new Block(
    position = new Position(x=2 ,y=7),
    image = "cartel-perdiste.png"
)

const cartelGanaste = new Block(
    position = new Position(x=2 ,y=7),
    image = "cartel-ganaste.png"
)

const vidas = new Block(
    position = new Position(x=8, y=0),
    image = "3-vidas.png"
)