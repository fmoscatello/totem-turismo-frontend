module UI.Hero exposing (hero)

import Html exposing (Html, a, div, h1, p, section, span, text)
import Html.Attributes exposing (class, href)
import UI.Common exposing (imagen, lineBreak)
import UI.Oferta exposing (ofertasId)


hero : Html msg
hero =
    section [ class "hero" ]
        [ div [ class "shape-purple" ] []
        , div [ class "shape-orange" ] []
        , div [ class "shape-red" ] []
        , heroContent
        , heroImage
        ]


heroContent : Html msg
heroContent =
    div [ class "hero-content" ]
        [ div [ class "eyebrow" ] [ text "VIAJES QUE DEJAN HUELLA" ]
        , h1 []
            [ span [ class "violeta" ] [ text "VIAJÁ." ]
            , lineBreak
            , span [ class "naranja" ] [ text "EXPLORÁ." ]
            , lineBreak
            , span [ class "rojo" ] [ text "VIVÍ." ]
            ]
        , p [ class "hero-description" ] [ text "Descubrí destinos increíbles, viví nuevas experiencias y dejá que nosotros nos ocupemos del resto." ]
        , a [ href <| "#" ++ ofertasId, class "btn-primary" ] [ text "EXPLORAR DESTINOS →" ]
        ]


heroImage : Html msg
heroImage =
    div [ class "hero-image-wrapper" ]
        [ imagen heroImageUrl "Destino de viaje" [ class "hero-image" ]
        , div [ class "flight-path" ]
            [ div [ class "plane" ] [ text "✈" ]
            ]
        ]


heroImageUrl : String
heroImageUrl =
    "https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=1200&q=85"
