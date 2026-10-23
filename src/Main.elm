module Main exposing (..)

import Html exposing (Html, div)
import UI.Beneficios exposing (beneficios)
import UI.Contacto exposing (cta)
import UI.Destino
import UI.Footer exposing (footer)
import UI.Header exposing (header)
import UI.Hero exposing (hero)
import UI.Oferta


type alias Model =
    { destinos : UI.Destino.Model
    , ofertas : UI.Oferta.Model
    }


init : Model
init =
    { destinos = UI.Destino.init
    , ofertas = UI.Oferta.init
    }


view : Model -> Html msg
view model =
    div []
        [ header
        , hero
        , beneficios
        , UI.Destino.view model.destinos
        , UI.Oferta.view model.ofertas
        , cta
        , footer
        ]
