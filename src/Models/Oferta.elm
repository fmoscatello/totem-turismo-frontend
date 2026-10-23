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
