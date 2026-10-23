module UI.Oferta exposing (Model, init, ofertasId, view)

import Html exposing (Html, a, article, div, h2, h3, p, section, small, span, text)
import Html.Attributes exposing (class, href, id)
import List exposing (map)
import Models.Oferta exposing (Oferta, ofertas)
import String exposing (join)
import Types.Async exposing (Async, matchAsync, return)
import UI.Common exposing (imagen)


type alias Model =
    { ofertas : Async (List Oferta) String
    }


init : Model
init =
    { ofertas =
        return ofertas
    }


ofertasId : String
ofertasId =
    "ofertas"


ofertasHeader : Html msg
ofertasHeader =
    div [ class "offers-headings" ]
        [ small [] [ text "PARA TU PRÓXIMA AVENTURA" ]
        , h2 [] [ text "OFERTAS DESTACADAS" ]
        ]


ofertasGrid : List Oferta -> Html msg
ofertasGrid ofertas =
    div [ class "offer-grid" ] <|
        map showOferta ofertas


showOferta : Oferta -> Html msg
showOferta oferta =
    article [ class "offer" ]
        [ div [ class "offer-image" ]
            [ imagen oferta.imagen oferta.nombre []
            ]
        , div [ class "offer-body" ]
            [ small []
                [ text oferta.duracion
                , h3 [] [ text oferta.nombre ]
                , p []
                    [ text <| join "-" oferta.tags
                    , div [ class "offer-bottom" ]
                        [ div [ class "price" ]
                            [ text oferta.precio
                            , span []
                                [ text "POR PERSONA"
                                , text " - "
                                , text oferta.base
                                ]
                            ]
                        , a [ class "offer-btn", href oferta.link ] [ text "->" ]
                        ]
                    ]
                ]
            ]
        ]


loading : Html msg
loading =
    text "Cargando ofertas..."


errorObteniendoOfertas : String -> Html msg
errorObteniendoOfertas err =
    text <| "No se pudieron obtener las ofertas" ++ err


showOfertas : Async (List Oferta) String -> Html msg
showOfertas =
    matchAsync loading ofertasGrid errorObteniendoOfertas


view : Model -> Html msg
view model =
    section [ class "offers", id ofertasId ]
        [ ofertasHeader
        , showOfertas model.ofertas
        ]
