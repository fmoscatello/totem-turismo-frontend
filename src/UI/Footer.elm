module UI.Footer exposing (footer)

-- import Env exposing (emailHref, instagramHref, whatsappHref)
-- import List exposing (map)

import Html exposing (Html {- , a -}, div {- , h4 -}, text)
import Html.Attributes exposing (class {- , href, title -})
import UI.Common exposing (logo)


footer : Html msg
footer =
    Html.footer [] [ footerTop, footerBottom ]



-- TODO Ver logo, original solo tiene texto


footerTop : Html msg
footerTop =
    div [ class "footer-top" ] [ logo [] ]



-- <|
-- div [] [ logo [] ]
-- :: map footerColumnToHtml footerColumns


footerBottom : Html msg
footerBottom =
    div [ class "footer-bottom" ] [ text "© 2026 Totem Viajes y Turismo · Todos los derechos reservados." ]



-- footerColumns : List FooterColumn
-- footerColumns =
--     [ FooterColumn "EXPLORÁ"
--         [ FooterColumnItem "Destinos" "#"
--         , FooterColumnItem "Paquetes" "#"
--         , FooterColumnItem "Ofertas" "#"
--         ]
--     , FooterColumn "TOTEM"
--         [ FooterColumnItem "Nosotros" "#"
--         , FooterColumnItem "Servicios" "#"
--         , FooterColumnItem "Contacto" "#"
--         ]
--     , FooterColumn "CONTACTO"
--         [ FooterColumnItem "WhatsApp" whatsappHref
--         , FooterColumnItem "Instagram" instagramHref
--         , FooterColumnItem "Email" emailHref
--         ]
--     ]
-- {- FooterColumnItem Title Link -}
-- type FooterColumnItem
--     = FooterColumnItem String String
-- {- FooterColumn Title Links -}
-- type FooterColumn
--     = FooterColumn String (List FooterColumnItem)
-- footerColumnItemToHtml : FooterColumnItem -> Html msg
-- footerColumnItemToHtml (FooterColumnItem title link) =
--     a [ href link ] [ text title ]
-- footerColumnToHtml : FooterColumn -> Html msg
-- footerColumnToHtml (FooterColumn title links) =
--     div [ class "footer-column" ] <|
--         h4 [] [ text title ]
--             :: map footerColumnItemToHtml links
