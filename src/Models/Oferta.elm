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
    [ norteArgentino, buenosAires, villaDeMerlo ]


norteArgentino : Oferta
norteArgentino =
    { imagen = ""
    , nombre = "Norte Argentino"
    , duracion = "6 Días - 4 Noches"
    , tags = [ "Salta", "Jujuy", "Quebrada de Humahuaca" ]
    , precio = "$499.99"
    , base = "Por persona - Base Doble"
    , link = "#"
    }


buenosAires : Oferta
buenosAires =
    { imagen = ""
    , nombre = "Buenos Aires"
    , duracion = "2 Días - 1 Noches"
    , tags = [ "Ciudad", "Cultura", "Gastronomía" ]
    , precio = "$149.99"
    , base = "Por persona - Base Cuádruple"
    , link = "#"
    }


villaDeMerlo : Oferta
villaDeMerlo =
    { imagen = ""
    , nombre = "Villa de Merlo"
    , duracion = "3 Días - 2 Noches"
    , tags = [ "Naturaleza", "Descanso", "Experiencias" ]
    , precio = "$249.99"
    , base = "Por persona - Base Doble"
    , link = "#"
    }
