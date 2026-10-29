module Env exposing (emailHref, instagramHref, whatsappHref)

{-| Entorno de la aplicación
-}


{-| Dirección de correo electrónico
-}
email : String
email =
    "ejemplo@ejemplo.com"


emailHref : String
emailHref =
    "mailto:" ++ email


{-| Número de Whatsapp
-}
whatsapp : String
whatsapp =
    "3435032161"


whatsappHref : String
whatsappHref =
    "https://wa.me/" ++ whatsapp


{-| Cuenta de Instagram
-}
instagram : String
instagram =
    "totemviajesok"


instagramHref : String
instagramHref =
    "https://www.instagram.com/" ++ instagram
