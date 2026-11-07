module Main exposing (..)

import Browser
import Html exposing (Html, div)
import UI.Beneficios exposing (beneficios)
import UI.Contacto exposing (cta)
import UI.Destino
import UI.Footer exposing (footer)
import UI.Header exposing (header)
import UI.Hero exposing (hero)
import UI.Oferta


main : Program () Model Msg
main =
    Browser.sandbox { init = init, view = view, update = update }


type Msg
    = Nothing


type alias Model =
    { destinos : UI.Destino.Model
    , ofertas : UI.Oferta.Model
    }


init : Model
init =
    { destinos = UI.Destino.init
    , ofertas = UI.Oferta.init
    }


update : Msg -> Model -> Model
update _ model =
    model


view : Model -> Html Msg
view model =
    div []
        [ header
        , hero
        , beneficios

        -- , UI.Destino.view model.destinos
        , UI.Oferta.view model.ofertas
        , cta
        , footer
        ]
