module UI.Contacto exposing (cta)

import Html exposing (Html, div, h2, p, section, text)
import Html.Attributes exposing (class)
import UI.Common exposing (simpleNavButton)


cta : Html msg
cta =
    section [ class "cta" ]
        [ div []
            [ h2 [] [ text "TU PRÓXIMA AVENTURA EMPIEZA ACÁ." ]
            , p [] [ text "Contanos qué destino tenés en mente y nosotros te ayudamos a hacerlo realidad. " ]
            ]
        , simpleNavButton "HABLÁ CON NOSOTROS →" "#" [ class "btn-primary" ]
        ]
