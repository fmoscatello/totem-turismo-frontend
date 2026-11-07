module UI.Contacto exposing (contactoId, cta)

import Env exposing ({- emailHref, -} instagramHref, whatsappHref)
import Html exposing (Html, div, h2, p, section, text)
import Html.Attributes exposing (class, id)
import UI.Common exposing (simpleNavButton)


contactoId : String
contactoId =
    "contacto"


cta : Html msg
cta =
    section [ class "cta", id contactoId ]
        [ div []
            [ h2 [] [ text "TU PRÓXIMA AVENTURA EMPIEZA ACÁ." ]
            , p [] [ text "Contanos qué destino tenés en mente y nosotros te ayudamos a hacerlo realidad. " ]
            ]
        , div [ class "cta-buttons" ]
            [ simpleNavButton "Whatsapp" whatsappHref [ class "btn-primary" ]
            , simpleNavButton "Instagram" instagramHref [ class "btn-primary" ]

            -- , simpleNavButton "Email" emailHref [ class "btn-primary" ]
            ]
        ]
