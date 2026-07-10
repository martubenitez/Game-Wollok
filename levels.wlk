import wollok.game.*
import player.*
import path-block.*
import finish-line.*
import enemy.*
import objetos.*

const bordeInferior = (0 .. game.width() * 4 - 1).map({x => game.at(x, 0)})
const bordeSuperior = (0 .. game.width() * 4 - 1).map({ x => game.at(x, game.width() * 4 - 1) })
const bordeIzquierdo = (1 .. game.height() * 4 - 2).map({ y => game.at(0, y) })
const bordeDerecho = (1 .. game.height() * 4 - 2).map({ y => game.at(game.width() * 4 - 1, y) })

const bordes = [bordeInferior, bordeSuperior, bordeIzquierdo, bordeDerecho].flatten()

const paredesInternas1 = [game.at(1,3),game.at(2,3),game.at(3,3),game.at(4,3),game.at(5,3),game.at(6,3),game.at(7,3),game.at(8,3),game.at(9,3),game.at(10,3),game.at(11,3),game.at(12,3),game.at(13,3),game.at(17,3),game.at(18,3),
    game.at(1,9),game.at(2,9),game.at(6,9),game.at(7,9),game.at(8,9),game.at(9,9),game.at(10,9),game.at(11,9),game.at(12,9),game.at(13,9),game.at(14,9),game.at(15,9),game.at(16,9),game.at(17,9),game.at(18,9),
    game.at(1,15),game.at(2,15),game.at(4,15),game.at(5,15),game.at(6,15),game.at(7,15),game.at(8,15),game.at(9,15),game.at(10,15),game.at(11,15),game.at(12,15),game.at(13,15),game.at(14,15),game.at(15,15),game.at(16,15),game.at(17,15),game.at(18,15)]

const paredesInternas2 = [
    game.at(1,3), game.at(1,14), game.at(2,3), game.at(2,14), game.at(3,3), game.at(3,7), game.at(3,8), 
    game.at(3,9), game.at(3,10), game.at(3,11), game.at(3,12), game.at(3,14), game.at(4,3), game.at(4,7), 
    game.at(4,14), game.at(4,16), game.at(4,17), game.at(5,3), game.at(5,7), game.at(5,14), game.at(5,16), 
    game.at(5,17), game.at(6,3), game.at(6,7), game.at(6,10), game.at(6,11), game.at(6,12), game.at(6,13), 
    game.at(6,14), game.at(6,16), game.at(6,17), game.at(7,3), game.at(7,7), game.at(7,10), game.at(7,16), 
    game.at(7,17), game.at(8,3), game.at(8,7), game.at(8,10), game.at(8,16), game.at(8,17), game.at(9,3), 
    game.at(9,7), game.at(9,10), game.at(9,13), game.at(9,14), game.at(9,15), game.at(9,16), game.at(9,17), 
    game.at(10,3), game.at(10,7), game.at(10,10), game.at(10,16), game.at(10,17), game.at(11,3), game.at(11,7), 
    game.at(11,10), game.at(11,16), game.at(11,17), game.at(12,3), game.at(12,7), game.at(12,10), game.at(12,11), 
    game.at(12,12), game.at(12,13), game.at(12,16), game.at(12,17), game.at(13,3), game.at(13,7), game.at(13,16), 
    game.at(13,17), game.at(14,3), game.at(14,7), game.at(14,16), game.at(14,17), game.at(15,3), game.at(15,4), 
    game.at(15,7), game.at(15,8), game.at(15,9), game.at(15,10), game.at(15,11), game.at(15,12), game.at(15,13), 
    game.at(15,14), game.at(15,15), game.at(15,16), game.at(15,17), game.at(16,9), game.at(17,9), game.at(17,10), 
    game.at(17,13), game.at(17,14), game.at(17,15), game.at(17,16), game.at(17,17), game.at(17,18), game.at(18,9)
]

const paredesInternas3 = [game.at(1,2), game.at(1,8), game.at(1,18), game.at(2,2), game.at(2,4), game.at(2,5), game.at(2,6), game.at(2,7),
    game.at(2,8), game.at(2,10), game.at(2,12), game.at(2,13), game.at(2,14), game.at(2,15), game.at(2,16), game.at(2,18),
    game.at(3,2), game.at(3,8), game.at(3,10), game.at(3,14), game.at(3,18), game.at(4,2), game.at(4,4), game.at(4,5),
    game.at(4,6), game.at(4,8), game.at(4,10), game.at(4,11), game.at(4,12), game.at(4,14), game.at(4,16), game.at(4,17),
    game.at(4,18), game.at(5,2), game.at(5,6), game.at(5,12), game.at(5,14), game.at(5,16), game.at(5,18), game.at(6,2),
    game.at(6,3), game.at(6,4), game.at(6,6), game.at(6,7), game.at(6,8), game.at(6,9), game.at(6,10), game.at(6,11),
    game.at(6,12), game.at(6,14), game.at(6,16), game.at(6,18), game.at(7,2), game.at(7,4), game.at(7,6), game.at(7,10),
    game.at(7,14), game.at(7,18), game.at(8,2), game.at(8,4), game.at(8,6), game.at(8,8), game.at(8,10), game.at(8,12),
    game.at(8,13), game.at(8,14), game.at(8,15), game.at(8,16), game.at(8,18), game.at(9,2), game.at(9,8), game.at(9,10),
    game.at(9,12), game.at(9,18), game.at(10,2), game.at(10,4), game.at(10,5), game.at(10,6), game.at(10,7), game.at(10,8),
    game.at(10,9), game.at(10,10), game.at(10,12), game.at(10,14), game.at(10,15), game.at(10,16), game.at(10,17), game.at(10,18),
    game.at(11,2), game.at(11,4), game.at(11,12), game.at(11,14), game.at(11,18), game.at(12,2), game.at(12,4), game.at(12,6),
    game.at(12,7), game.at(12,8), game.at(12,9), game.at(12,10), game.at(12,11), game.at(12,12), game.at(12,14), game.at(12,16),
    game.at(12,18), game.at(13,2), game.at(13,4), game.at(13,10), game.at(13,14), game.at(13,16), game.at(13,18), game.at(14,2),
    game.at(14,3), game.at(14,4), game.at(14,5), game.at(14,6), game.at(14,7), game.at(14,8), game.at(14,10), game.at(14,12),
    game.at(14,13), game.at(14,14), game.at(14,16), game.at(14,18), game.at(15,6), game.at(15,10), game.at(15,14), game.at(15,16),
    game.at(15,18), game.at(16,1), game.at(16,2), game.at(16,3), game.at(16,4), game.at(16,6), game.at(16,8), game.at(16,9),
    game.at(16,10), game.at(16,11), game.at(16,12), game.at(16,14), game.at(16,16), game.at(16,18), game.at(17,8), game.at(17,16),
    game.at(18,1), game.at(18,2), game.at(18,3), game.at(18,4), game.at(18,5), game.at(18,6), game.at(18,7), game.at(18,8),
    game.at(18,9), game.at(18,10), game.at(18,11), game.at(18,12), game.at(18,13), game.at(18,14), game.at(18,15), game.at(18,16), game.at(18,17), game.at(18,18)]

class Nivel {    
    method bloques()
    const property posicionLlaves
    const property posicionPuerta
    const property posicionEnemigo
    
    const property enemigos = []
    const property puertas = []
    const property llaves = []

    method iniciar(){
        //aca se dibuja el laberinto.
        //se instancian los bloques en distintas posiciones
        player.position(new Position(x = 1, y = 1))
        player.llaves(0)

        self.bloques().forEach{posicion => self.agregarBloque(posicion)}

        posicionLlaves.forEach{posicion => self.agregarLlave(posicion)}

        posicionPuerta.forEach{posicion => self.agregarPuerta(posicion)}

        posicionEnemigo.forEach{posicion => self.agregarEnemigo(posicion)}
    }

    method reiniciar(){
        admNiveles.borrarVisuales()

        self.iniciar()

        game.addVisual(player)

        game.addVisual(vidas)
    }

    method agregarEnemigo(posicion) {
        const nuevoEnemigo = new Enemy (position = posicion)
        game.addVisual(nuevoEnemigo)
        enemigos.add(nuevoEnemigo)

        game.onCollideDo(nuevoEnemigo, {objeto => if(objeto.esPlayer()) admNiveles.jugadorPierdeVida() })
    }

    method agregarBloque(_position){
        const nuevoBloque = new Block(position = _position, image = "bloque.png")
        game.addVisual(nuevoBloque)
    }

    method agregarLlave(_posicion){
        const nuevaLlave = new GameKey(position = _posicion)
        game.addVisual(nuevaLlave)
        llaves.add(nuevaLlave)
    }

    method agregarPuerta(_posicion){
        const nuevaPuerta = new Door(position = _posicion)
        game.addVisual(nuevaPuerta)
        puertas.add(nuevaPuerta)
    }

    method sePuedeMover(nuevaPosicionJugador) = !puertas.any{puerta => nuevaPosicionJugador == puerta.position()}

    method sePaso(posicion) = !posicion.y().between(0, 19)
}



object laberinto1 inherits Nivel(posicionEnemigo = [game.at(15, 12)], posicionLlaves = [game.at(15, 14)], posicionPuerta = [game.at(3,15)]) {
    override method bloques() {
        const bordes1 = []
        bordes1.addAll(bordes)
        bordes1.removeAllSuchThat({posicion => posicion == exitPosition1})
        return [paredesInternas1, bordes1].flatten()
    }

    const exitPosition1 = game.at(18, 19)
}

object laberinto2 inherits Nivel(posicionEnemigo = [game.at(1,18)], posicionLlaves = [], posicionPuerta = []){
    override method bloques() {
        const bordes2 = []
        bordes2.addAll(bordes)
        bordes2.removeAllSuchThat({posicion => posicion == exitPosition2})
        return [paredesInternas2, bordes2].flatten()
    }

    const exitPosition2 = game.at(18, 19)
}

object laberinto3 inherits Nivel(posicionEnemigo = [], posicionLlaves = [game.at(17, 1), game.at(3, 7), game.at(17, 9)], posicionPuerta = [game.at(17, 14)]) {
    override method bloques() {
        const bordes3 = []
        bordes3.addAll(bordes)
        bordes3.removeAllSuchThat({posicion => posicion == exitPosition3})
        return [paredesInternas3, bordes3].flatten()
    }

    const property exitPosition3 = game.at(17,19)
}


object laberinto4 {
    const property caminoRandom = []
    var caminoBorrado = false
    const property enemigos = []
    var posicionPerdedora = null

    method bloquesVisuales() = self.bloques() + self.piso() + self.lineaFinal()

    method bloques() {
        const bordes2 = []
        bordes2.addAll(bordes)
        bordes2.removeAllSuchThat({posicion => posicion.y() == game.height() - 1 && posicion.x().limitBetween(1, game.width() - 2) == posicion.x()})

        return bordes2
    }

    method piso() {
        const bloquesPiso = []
        const filas = (1 .. game.height() - 2)
        filas.forEach({y => bloquesPiso.addAll((1 .. game.width() - 2).filter({x => x % 2 != 0 and y % 2 != 0}).map({x => game.at(x, y)}))})

        return bloquesPiso
    }

    method lineaFinal() {
        const posicionesLineaFinal = []
        posicionesLineaFinal.addAll((1..18).filter({x => x % 2 != 0}).map({x => game.at(x, game.height() - 1)}))
        return posicionesLineaFinal
    }

    method iniciar() {
        player.position(new Position(x = game.width()/2, y = 1))
        player.image("player-up.png")

        self.bloques().forEach{posicion => self.agregarBorde(posicion)}

        self.piso().forEach{posicion => self.agregarBloque(posicion)}
        
        self.lineaFinal().forEach{posicion => self.agregarLineaFinal(posicion)}

        self.inicializarCaminoRandom()
        self.mostrarCamino(0)
    }

    method inicializarCaminoRandom() {
        const primerBloque = game.at((1 .. game.width() - 2).anyOne(), 3)

        const resultado = self.obtenerBloque2x2(primerBloque)
        const primerBloque2x2 = resultado.get(0)
        const bloqueDerecha = resultado.get(2)
        const bloqueIzquierda = resultado.get(3)

        self.caminoRandom(primerBloque2x2, primerBloque.up(1), bloqueDerecha, bloqueIzquierda)
    }

    method reiniciar() {
        caminoBorrado = false
        posicionPerdedora.image("bloque-rojo.png")
        game.schedule(5000, { =>
            player.position(new Position(x = game.width() / 2, y = 1))
            posicionPerdedora.image("bloque-nivel-2.png")
            self.mostrarCamino(0)            
        })
    }
    
    method obtenerBloque2x2(nextPosition) {
        var bloque2x2Arriba
        var bloque2x2Derecha
        var bloque2x2Izquierda
        const bloque2x2 = [nextPosition]
        
        if (nextPosition.y() % 2 == 0) {
            if (nextPosition.x() % 2 == 0) {
                bloque2x2.add(nextPosition.left(1))
                bloque2x2.add(nextPosition.down(1).left(1))
                bloque2x2Derecha = nextPosition
                bloque2x2Izquierda = nextPosition.down(1).left(1)
            } else {
                bloque2x2.add(nextPosition.right(1))
                bloque2x2.add(nextPosition.down(1).right(1))
                bloque2x2Derecha = nextPosition.right(1)
                bloque2x2Izquierda = nextPosition.down(1)
            }
            bloque2x2.add(nextPosition.down(1))
            bloque2x2Arriba = nextPosition
        } else {
            if (nextPosition.x() % 2 == 0) {
                bloque2x2.add(nextPosition.left(1))
                bloque2x2.add(nextPosition.up(1).left(1))
                bloque2x2Derecha = nextPosition
                bloque2x2Izquierda = nextPosition.left(1)
            } else {
                bloque2x2.add(nextPosition.right(1))
                bloque2x2.add(nextPosition.up(1).right(1))
                bloque2x2Derecha = nextPosition.right(1)
                bloque2x2Izquierda = nextPosition
            }
            bloque2x2Arriba = nextPosition.up(1)
            bloque2x2.add(nextPosition.up(1))
        }


        return [bloque2x2, bloque2x2Arriba, bloque2x2Derecha, bloque2x2Izquierda]
    }

    method caminoRandom(nuevoBloque2x2, posicionArribaNuevoBloque, posicionDerechaNuevoBloque, posicionIzquierdaNuevoBloque) {
        caminoRandom.addAll(nuevoBloque2x2)

        const posiblesProximasPosiciones = [posicionIzquierdaNuevoBloque.left(1), posicionArribaNuevoBloque.up(1), posicionDerechaNuevoBloque.right(1)]

        if(caminoRandom.size() < 5) posiblesProximasPosiciones.removeAllSuchThat({position => position != posiblesProximasPosiciones.get(1)}) // Si es el segundo bloque que vaya hacia arriba asi no hay dos posibilidades en la primera linea

        const posiblesProximasPosicionesFiltradas = posiblesProximasPosiciones.filter({posicion => // Filtro las nuevas opciones
            const posicionesProhibidasIzquierda = #{posicion.down(1), posicion.down(1).left(1), posicion.left(1)}
            const posicionesProhibidasDerecha = #{posicion.down(1), posicion.down(1).right(1), posicion.right(1)}

            !caminoRandom.contains(posicion) and // Que no se haya usado ya
            !posicionesProhibidasIzquierda.all({posicion => caminoRandom.contains(posicion)}) and // Que el camino no se haga doble hacia la izquierda
            !posicionesProhibidasDerecha.all({posicion => caminoRandom.contains(posicion)}) and // Que el camino no se haga doble hacia la derecha
            posicion.x().limitBetween(1, game.width() - 3) == posicion.x() // Que el camino no se vaya de los limites 
        })

        const indexProximaPosicion = (0 .. posiblesProximasPosicionesFiltradas.size() - 1).anyOne()

        const proximaPosicion = posiblesProximasPosicionesFiltradas.get(indexProximaPosicion)

        const resultado = self.obtenerBloque2x2(proximaPosicion)

        const bloque2x2 = resultado.get(0)
        const bloque2x2Arriba = resultado.get(1)
        const bloque2x2Derecha = resultado.get(2)
        const bloque2x2Izquierda = resultado.get(3)

        if(proximaPosicion.y() == game.height() - 3) caminoRandom.addAll(bloque2x2) else self.caminoRandom(bloque2x2, bloque2x2Arriba, bloque2x2Derecha, bloque2x2Izquierda)  
    }


    method borrarCamino(index) {
        const posicion = caminoRandom.get(index)
        
        if(self.esBloqueImpar(posicion)) {
            const bloque = game.getObjectsIn(posicion).get(0)
            bloque.image("bloque-nivel-2.png")
        }

        if(caminoRandom.size() - 1 > index) game.schedule(100, { => self.borrarCamino(index + 1)}) else caminoBorrado = true
    }

    method agregarBorde(_position){
        const nuevoBorde = new Block(position = _position)
        game.addVisual(nuevoBorde)
    }

    method agregarBloque(_position){
        const nuevoBloque = new PathBlock(position = _position)
        game.addVisual(nuevoBloque)
    }

    method agregarLineaFinal(_position){ 
        const bloqueLineaFinal = new FinishLine(position = _position)
        game.addVisual(bloqueLineaFinal)
    }

    method mostrarCamino(index) {
        const _position = caminoRandom.get(index)
        
        if(self.esBloqueImpar(_position)) {
            const bloque = game.getObjectsIn(_position).get(0)
            bloque.image("bloque-camino-random.png")
        }

        if(caminoRandom.size() - 1 > index) game.schedule(100, { => self.mostrarCamino(index+1)}) else game.schedule(10000, { => self.borrarCamino(0) })
    }

    method sePuedeMover(nuevaPosicion) {
        if (caminoBorrado) {
            const posicionBloqueImpar = self.obtenerBloque2x2(nuevaPosicion).last()
            const bloque = game.getObjectsIn(posicionBloqueImpar).get(0)

            if (caminoRandom.contains(nuevaPosicion)) {
                bloque.image("bloque-verde.png")
                return true
            } else if(nuevaPosicion.y() < 3) {
                return true
            } else {
                posicionPerdedora = bloque
                admNiveles.jugadorPierdeVida()
                return false
             }
        } else return false
    }

    method esBloqueImpar(_position) = _position.x() % 2 != 0 and _position.y() % 2 != 0

    method sePaso(_position) = _position.y() == game.height() - 1
}

object admNiveles {
    const laberintos = [laberinto1, laberinto2, laberinto3, laberinto4]
    
    var property laberintoActual = 0
    method nivelActual() = laberintos.get(laberintoActual)
    method bloquesVisuales() = self.nivelActual().bloquesVisuales()
    var property gameStarted = false

    method iniciarJuego(){
        if(not gameStarted){
            gameStarted = true
            game.addVisual(fondo)
            game.addVisual(player)
            game.boardGround("fondo.png")
            self.nivelActual().iniciar()
            game.addVisual(vidas)
        }
    }

    method borrarVisuales() {
      game.allVisuals().forEach({ visual => game.removeVisual(visual) })
      game.addVisual(fondo)
    }

    method reiniciarJuego(){
        if(player.gameOver()) {
            self.borrarVisuales()

            laberintoActual = 0
            self.nivelActual().iniciar()
            player.vidas(3)

            player.gameOver(false)
            game.addVisual(player)
            vidas.image(player.vidas().toString() + "-vidas.png")
            game.addVisual(vidas)
        }
    }

    method abrirPuerta(posicion) { self.nivelActual().puertas().clear() }

    method pasarNivel() {
        self.borrarVisuales()

        if (laberintoActual < laberintos.size() - 1) {
            laberintoActual += 1 

            self.nivelActual().iniciar()
            game.addVisual(player)
            game.addVisual(vidas)
        } else self.ganaste()
    }

    method ganaste(){
        game.addVisual(cartelGanaste)
        player.gameOver(true)
    }

    method jugadorPierdeVida() {
        player.vidas(player.vidas() - 1)
        if(player.vidas() > 0) self.nivelActual().reiniciar() else player.perdiste()
        vidas.image(player.vidas().toString() + "-vidas.png")
    }

    method hayPared(nuevaPosicion) = self.nivelActual().bloques().any{ posicion => nuevaPosicion == posicion }
}

object fondo{
    var property position = new Position(x=0, y=0)
    var property image = "fondo.png"
}