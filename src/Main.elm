module Main exposing (..)

import Html exposing (Html, div, text)
import UI.Beneficios exposing (beneficios)
import UI.Contacto exposing (cta)
import UI.Destinos
import UI.Footer exposing (footer)
import UI.Header exposing (header)
import UI.Hero exposing (hero)


type alias Model =
    { destinos : UI.Destinos.Model }


view : Model -> Html msg
view _ =
    div []
        [ header
        , hero
        , beneficios
        , div [] [ text "Destinos" ]
        , div [] [ text "Ofertas" ]
        , cta
        , footer
        ]
