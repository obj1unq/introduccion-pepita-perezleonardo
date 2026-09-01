object pepita {
  var energia = 100
  
  method volar(metros) {
    energia = energia - (10 + metros/10)

  }
  method descansar(){
    energia = energia + 10
  }
  method necesitaDescansar() {
    return energia < 30
  }
  method comer(alimento){
    energia = energia + alimento.aporteCalorico()
  }
}
object alpiste {
  var calorias = 25

  method aporteCalorico(){
    return calorias
  }
}

object manzana {
  const calorias = 20
  var madurez = 1

  method aporteCalorico(){
    return if (madurez == 3) 0 else calorias * madurez
  }

}

object pepon{
  var energia = 30
  method comer(alimento){
    energia = energia + (alimento.aporteCalorico()/2)
  }
  method volar (kilometros){
    energia = energia - 20 -(2*kilometros)
  }

  method necesitaDescansar(){
    return energia < 34
  }
  method descansar(){
    energia = energia + 10
  }
}

object rebeca{
  var ave = pepita
  var cenas = 0
  method ave(_ave){
    ave = _ave
  }

  method alimentar(alimento){
    ave.comer(alimento)
    cenas = cenas+1
  }

  method entrenar(_ave){
    self.ave(_ave)
    cenas = 0
  }
  method cenas(){
    return cenas
  }
}