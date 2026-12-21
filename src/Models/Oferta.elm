module Models.Oferta exposing (..)


type alias Oferta =
    { imagen : String
    , nombre : String
    , duracion : String
    , tags : List String
    , precio : String
    , base : String
    , link : String
    }


ofertas : List Oferta
ofertas =
    -- [ norteArgentino, buenosAires, villaDeMerlo ]
    [ bombasYBombinhas, torres, canasvieiras, camboriu, laguna, villaCarlosPaz, marDelPlata ]


bombasYBombinhas : Oferta
bombasYBombinhas =
    { imagen = "assets/img/bombas-bonbinhas.jpg", nombre = "Bombas Y Bombinhas ", duracion = "7 noches de alojamiento con desayuno", tags = [ "Salida en Bus", "Servicio de Abordo", "Coordinador" ], precio = "U$D 627 ", base = "Asistencia medica incluida", link = "#" }


torres : Oferta
torres =
    { imagen = "assets/img/torres.jpg", nombre = "Torres ", duracion = "7 noches de alojamiento con media pensión", tags = [ "Salida en Bus", "Servicio de Abordo", "Coordinador" ], precio = "U$D 590 ", base = "Asistencia medica incluida", link = "#" }


canasvieiras : Oferta
canasvieiras =
    { imagen = "assets/img/canasvieiras.jpeg", nombre = "Canasvieiras ", duracion = "7 noches de alojamiento con desayuno", tags = [ "Salida en Bus", "Servicio de Abordo", "Coordinador" ], precio = "U$D 497 ", base = "Asistencia medica incluida", link = "#" }


camboriu : Oferta
camboriu =
    { imagen = "assets/img/camboriu.jpg", nombre = "Camboriu ", duracion = "7 noches de alojamiento con desayuno", tags = [ "Salida en Bus", "Servicio de Abordo", "Coordinador" ], precio = "U$D 560 ", base = "Asistencia medica incluida", link = "#" }


laguna : Oferta
laguna =
    { imagen = "assets/img/laguna.jpg", nombre = "Laguna ", duracion = "7 noches de alojamiento con media pensión", tags = [ "Salida en Bus", "Servicio de Abordo", "Coordinador" ], precio = "U$D 510 ", base = "Asistencia medica incluida", link = "#" }


villaCarlosPaz : Oferta
villaCarlosPaz =
    { imagen = "assets/img/villa-carlos-paz.jpeg", nombre = "Villa Carlos Paz", duracion = "5 noches Con media persión", tags = [ "Salida en Bus", "Hoteles 2, 3 y 4 ★", "Coordinador en viaje" ], precio = "$349.999", base = "Base doble", link = "#" }


marDelPlata : Oferta
marDelPlata =
    { imagen = "assets/img/mar-del-plata.jpeg", nombre = "Mar del plata", duracion = "Salidas de 3, 5 y 7 noches", tags = [ "Salida en Bus", "Hoteles 2, 3 y 4 ★", "Coordinador en viaje" ], precio = "$449.999", base = "Base doble", link = "#" }



-- TODO No se están usando


norteArgentino : Oferta
norteArgentino =
    { imagen = "https://images.unsplash.com/photo-1530789253388-582c481c54b0?auto=format&fit=crop&w=900&q=80"
    , nombre = "Norte Argentino"
    , duracion = "6 Días - 4 Noches"
    , tags = [ "Salta", "Jujuy", "Quebrada de Humahuaca" ]
    , precio = "$499.99"
    , base = "Por persona - Base Doble"
    , link = "#"
    }


buenosAires : Oferta
buenosAires =
    { imagen = "https://images.unsplash.com/photo-1585208798174-6cedd86e019a?auto=format&fit=crop&w=900&q=80"
    , nombre = "Buenos Aires"
    , duracion = "2 Días - 1 Noches"
    , tags = [ "Ciudad", "Cultura", "Gastronomía" ]
    , precio = "$149.99"
    , base = "Por persona - Base Cuádruple"
    , link = "#"
    }


villaDeMerlo : Oferta
villaDeMerlo =
    { imagen = "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=80"
    , nombre = "Villa de Merlo"
    , duracion = "3 Días - 2 Noches"
    , tags = [ "Naturaleza", "Descanso", "Experiencias" ]
    , precio = "$249.99"
    , base = "Por persona - Base Doble"
    , link = "#"
    }
