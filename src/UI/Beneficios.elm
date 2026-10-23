module UI.Beneficios exposing (beneficios)

import Html exposing (Html, div, h4, p, section, text)
import Html.Attributes exposing (class)
import List exposing (map)


beneficios : Html msg
beneficios =
    section [ class "benefits" ] <| map toHtml listaBeneficios


listaBeneficios : List Beneficio
listaBeneficios =
    [ Beneficio "🧳" "PAQUETES " "Opciones para todos los gustos."
    , Beneficio "📍" "DESTINOS " "Argentina y el mundo."
    , Beneficio "📸" "EXPERIENCIAS " "Momentos para recordar."
    , Beneficio "💜" "ATENCIÓN " "Siempre estamos para ayudarte."
    ]



{-
   Beneficion Icon Titulo Desc
-}


type Beneficio
    = Beneficio String String String


toHtml : Beneficio -> Html msg
toHtml (Beneficio icon titulo desc) =
    div [ class "benefit" ]
        [ div [ class "benefit-icon" ] [ text icon ]
        , div []
            [ h4 [] [ text titulo ]
            , p [] [ text desc ]
            ]
        ]
