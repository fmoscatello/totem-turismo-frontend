module Models.Destino exposing (Destino, destinos)


type alias Destino =
    { tag : String
    , pais : String
    , ciudad : String
    , imagen : String
    , link : String
    }


destinos : List Destino
destinos =
    [ cancun
    , bariloche
    , paris
    , bali
    , buenosAires
    , salta
    ]


cancun : Destino
cancun =
    { tag = "Playa"
    , pais = "México"
    , ciudad = "Cancún"
    , imagen = "https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?auto=format&fit=crop&w=700&q=80"
    , link = "#"
    }


bariloche : Destino
bariloche =
    { tag = "Mantaña"
    , pais = "Argentina"
    , ciudad = "Bariloche"
    , imagen = "https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?auto=format&fit=crop&w=700&q=80"
    , link = "#"
    }


paris : Destino
paris =
    { tag = "Europa"
    , pais = "Francia"
    , ciudad = "parís"
    , imagen = "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=700&q=80"
    , link = "#"
    }


bali : Destino
bali =
    { tag = "Exótico"
    , pais = "Indonesia"
    , ciudad = "bali"
    , imagen = "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=700&q=80"
    , link = "#"
    }


buenosAires : Destino
buenosAires =
    { tag = "Ciudad"
    , pais = "Argentina"
    , ciudad = "Buenos Aires"
    , imagen = "https://images.unsplash.com/photo-1612294037637-2c4f129025a3?auto=format&fit=crop&w=700&q=80"
    , link = "#"
    }


salta : Destino
salta =
    { tag = "ventura"
    , pais = "Argentina"
    , ciudad = "Salta"
    , imagen = "https://images.unsplash.com/photo-1548013146-72479768bada?auto=format&fit=crop&w=700&q=80"
    , link = "#"
    }
