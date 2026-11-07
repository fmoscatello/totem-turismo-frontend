module UI.Common exposing (imagen, lineBreak, logo, simpleNavButton)

import Html exposing (Attribute, Html, a, br, div, img, span, text)
import Html.Attributes exposing (alt, class, height, href, src, width)


logo : List (Attribute msg) -> Html msg
logo attrs =
    a (class "logo" :: attrs)
        [ imagen "assets/logo.png" "Logo" [ class "logo-icon" ]
        , div [ class "logo-text" ]
            [ text "TOTEM"
            , span [] [ text "VIAJES Y TURISMO" ]
            ]
        ]


lineBreak : Html msg
lineBreak =
    br [] []


imagen : String -> String -> List (Attribute msg) -> Html msg
imagen iSrc iAlt attrs =
    img (src iSrc :: alt iAlt :: attrs) []


simpleNavButton : String -> String -> List (Attribute msg) -> Html msg
simpleNavButton title bHref attrs =
    a (href bHref :: attrs) [ text title ]
