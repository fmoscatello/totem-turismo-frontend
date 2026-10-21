module UI.Header exposing (header)

import Html exposing (Html, a, div, nav, span, text)
import Html.Attributes exposing (class, href)
import List exposing (map)
import String exposing (toUpper)
import UI.Common exposing (logo)


header : Html ()
header =
    Html.header []
        [ logo [ href "#" ]
        , menu
        ]


menu : Html ()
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


toHtml : MenuItem -> Html ()
toHtml (MenuItem label link clase) =
    a [ href link, class clase ] [ text <| toUpper label ]
