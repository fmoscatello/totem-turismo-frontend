module Types.Async exposing (Async, matchAsync, return, throw)


type Async a e
    = Loading
    | Data a
    | Error e


matchAsync : a -> (t -> a) -> (e -> a) -> Async t e -> a
matchAsync onLoading onData onError async =
    case async of
        Loading ->
            onLoading

        Data t ->
            onData t

        Error e ->
            onError e


return : a -> Async a e
return data =
    Data data


throw : e -> Async a e
throw err =
    Error err
