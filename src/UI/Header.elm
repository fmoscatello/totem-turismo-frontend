module UI.Header exposing (header)

import Html exposing (Html, a, nav, text)
import Html.Attributes exposing (class, href)
import List exposing (map)
import String exposing (toUpper)
import UI.Common exposing (logo)


header : Html msg
header =
    Html.header []
        [ logo [ href "#" ]
        , menu
        ]


menu : Html msg
menu =
    nav [] <| map toHtml items


items : List MenuItem
items =
    [ MenuItem "INICIO" "#" ""
    , MenuItem "DESTINOS" "#destinos" ""
    , MenuItem "PAQUETES" "#ofertas" ""
    , MenuItem "SERVICIOS" "#" ""
    , MenuItem "NOSOTROS" "#" ""
    , MenuItem "CONTACTO" "#" ""
    , MenuItem "☎ ESCRIBINOS" "#" "btn-whatsapp"
    ]



{- MenuItem Label Link Class -}


type MenuItem
    = MenuItem String String String


toHtml : MenuItem -> Html msg
toHtml (MenuItem label link clase) =
    a [ href link, class clase ] [ text <| toUpper label ]
