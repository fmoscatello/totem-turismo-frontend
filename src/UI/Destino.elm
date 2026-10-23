module UI.Destino exposing (Model, destinosId, view)

import Html exposing (Html, a, div, h2, h3, p, section, small, span, text)
import Html.Attributes exposing (class, href, id)
import List exposing (map)
import Models.Destino exposing (Destino)
import Types.Async exposing (Async(..), matchAsync)
import UI.Common exposing (imagen)


type alias Model =
    { destinos : Async (List Destino) String
    }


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
    div [ class "destinos-grid" ] <| map showDestino destinos


showDestino : Destino -> Html msg
showDestino viaje =
    a [ class "destination", href viaje.link ]
        [ imagen viaje.imagen viaje.ciudad []
        , div [ class "destination-info" ]
            [ span [ class "destination-tag" ] [ text viaje.tag ]
            , h3 [] [ text viaje.ciudad ]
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
