BUILD_COM=node_modules/elm/bin/elm make
SOURCE=src/Main.elm
OUTPUT=dist/elm.js


prod:
	$(BUILD_COM) $(SOURCE) --optimize --output $(OUTPUT)

dev:
	$(BUILD_COM) $(SOURCE) $(OUTPUT)
