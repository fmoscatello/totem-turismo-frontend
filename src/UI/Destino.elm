module UI.Destino exposing (Model, destinosId, init, view)

import Html exposing (Html, a, div, h2, h3, p, section, small, span, text)
import Html.Attributes exposing (class, href, id)
import List exposing (map)
import Models.Destino exposing (Destino, destinos)
import String exposing (toUpper)
import Types.Async exposing (Async(..), matchAsync, return)
import UI.Common exposing (imagen)


type alias Model =
    { destinos : Async (List Destino) String
    }


init : Model
init =
    { destinos = return destinos }


destinosId : String
destinosId =
    "destinos"


destinosHeader : Html msg
destinosHeader =
    div [ class "section-heading" ]
        [ div []
            [ small [] [ text "ELEGÍ TU PRÓXIMA AVENTURA" ]
            , h2 [] [ text "DESTINOS" ]
            ]
        , a [ href "#", class "see-all" ] [ text "VER TODOS →" ]
        ]


destinosGrid : List Destino -> Html msg
destinosGrid destinos =
    div [ class "destination-grid" ] <| map showDestino destinos


showDestino : Destino -> Html msg
showDestino viaje =
    a [ class "destination", href viaje.link ]
        [ imagen viaje.imagen viaje.ciudad []
        , div [ class "destination-info" ]
            [ span [ class "destination-tag" ] [ text <| toUpper viaje.tag ]
            , h3 [] [ text <| toUpper viaje.ciudad ]
            , p [] [ text viaje.pais ]
            ]
        ]


loading : Html msg
loading =
    text "Cargando destinos..."


errorObteniendoDestino : String -> Html msg
errorObteniendoDestino err =
    text <| "No se pudieron obtener los destinos" ++ err


showDestinos : Async (List Destino) String -> Html msg
showDestinos =
    matchAsync loading destinosGrid errorObteniendoDestino


view : Model -> Html msg
view model =
    section [ class "destinations", id destinosId ]
        [ destinosHeader, showDestinos model.destinos ]
