object neo{
    var energia= 100
    method saltar(){
        energia = energia / 2
    }
    method vitalidad(){
        return energia/10
    }
    method esElElegido(){
        return true
    }
}

object morfeo{
    var estaDescansado= true
    var vitalidad = 8

    method esElElegido(){
        return false
    }

    method vitalidad(){
        return vitalidad
    }

    method saltar(){
        estaDescansado = not estaDescansado
        vitalidad = 0.max(vitalidad - 1)
    }
}

object trinity{
    method vitalidad(){
        return 0
    }

    method saltar(){}

    method esElElegido(){
        return false
    }
}