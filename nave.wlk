import matrix.*
object nave{
    const tripulacion = [trinity, neo, morfeo]

    method subirPasajero(pasajero){
        if (tripulacion.contains(pasajero)){
            self.error("El pasajero se encuentra en la nave")
        }
        tripulacion.add(pasajero)     
    }

    method bajarPasajero(pasajero){
        if (tripulacion.contains(pasajero)){
            tripulacion.remove(pasajero)
        }
    }

    method cantPasajeros(){
        return tripulacion.size()
    }

    method pasajeroMayorVitalidad(){
        return tripulacion.max({pasajero => pasajero.vitalidad()})
    }

    method pasajeroMenorVitalidad(){
        return tripulacion.min({pasajero => pasajero.vitalidad()})
    }
    method naveEquilibrada(){
        return self.pasajeroMenorVitalidad().vitalidad() <= self.pasajeroMayorVitalidad().vitalidad() * 2
    }

    method estaElElegido(){
        return tripulacion.any({pasajero => pasajero.esElElegido()})
    }

    method saltar(unaLista){
        return unaLista.forEach({pasajero => pasajero.saltar()})
    }

    method chocar(){
        self.saltar(tripulacion)
        tripulacion.forEach({pasajero => self.bajarPasajero(pasajero)})
    }

    method acelerar(){
        self.saltar(self.noElegidos())

    }

    method noElegidos(){
        return tripulacion.filter({pasajero =>  not pasajero.esElElegido()})
    }

    method vitalidades(){
        return tripulacion.map({pasajero => pasajero.vitalidad()})
    }

    method menorVitalidadAMayor(){
        return tripulacion.sortBy({pasajero, otroPasajero => pasajero.vitalidad() < otroPasajero.vitalidad()})
    }

    method cualquierPasajero(){
        return tripulacion.anyOne()
    } 

    method cantidadNoElegidos(){
        return tripulacion.count({pasajero=> not pasajero.esElElegido()})
    }
} 
