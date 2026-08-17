APP     := Nitpick
CONFIG  := Debug
DERIVED := build
PRODUCT := $(DERIVED)/Build/Products/$(CONFIG)/$(APP).app
IDENTITY := Nitpick Local Signing

.PHONY: gen build run stop clean identity check icon test install

## Regenerate Nitpick.xcodeproj from project.yml
gen:
	xcodegen generate

## Build the app
build: gen
	xcodebuild -project $(APP).xcodeproj -scheme $(APP) \
		-configuration $(CONFIG) -derivedDataPath $(DERIVED) \
		build | grep -E "error:|warning:|BUILD" || true

## Rebuild and relaunch
run: stop build
	open $(PRODUCT)

stop:
	@pkill -x $(APP) 2>/dev/null || true

clean:
	rm -rf $(DERIVED) $(APP).xcodeproj

## Show what the signature and permissions actually look like
check:
	@echo "identity:"
	@security find-identity -p codesigning 2>&1 | grep -c "$(IDENTITY)" | sed 's/^/  found: /'
	@echo "designated requirement:"
	@codesign -d -r- $(PRODUCT) 2>&1 | grep designated | sed 's/^/  /'

## Rebuild AppIcon.icns from assets/icon.svg
icon:
	@rm -rf assets/AppIcon.iconset && mkdir -p assets/AppIcon.iconset
	@qlmanage -t -s 1024 assets/icon.svg -o /tmp/nitpick-icon >/dev/null 2>&1
	@m=/tmp/nitpick-icon/icon.svg.png; d=assets/AppIcon.iconset; \
	sips -z 16 16     $$m --out $$d/icon_16x16.png      >/dev/null; \
	sips -z 32 32     $$m --out $$d/icon_16x16@2x.png   >/dev/null; \
	sips -z 32 32     $$m --out $$d/icon_32x32.png      >/dev/null; \
	sips -z 64 64     $$m --out $$d/icon_32x32@2x.png   >/dev/null; \
	sips -z 128 128   $$m --out $$d/icon_128x128.png    >/dev/null; \
	sips -z 256 256   $$m --out $$d/icon_128x128@2x.png >/dev/null; \
	sips -z 256 256   $$m --out $$d/icon_256x256.png    >/dev/null; \
	sips -z 512 512   $$m --out $$d/icon_256x256@2x.png >/dev/null; \
	sips -z 512 512   $$m --out $$d/icon_512x512.png    >/dev/null; \
	cp $$m $$d/icon_512x512@2x.png
	@iconutil -c icns assets/AppIcon.iconset -o assets/AppIcon.icns
	@echo "assets/AppIcon.icns rebuilt"

## Run the test suite
test: gen
	xcodebuild test -project $(APP).xcodeproj -scheme $(APP) \
		-destination 'platform=macOS' -derivedDataPath $(DERIVED) 2>&1 \
		| grep -E "Executed [0-9]+ test|XCTAssert.* failed|\*\* TEST"

## Build a Release copy and install it into /Applications
install: gen
	xcodebuild -project $(APP).xcodeproj -scheme $(APP) -configuration Release \
		-derivedDataPath $(DERIVED) build | tail -2
	@pkill -x $(APP) 2>/dev/null || true
	rm -rf /Applications/$(APP).app
	cp -R $(DERIVED)/Build/Products/Release/$(APP).app /Applications/
	@echo "installed to /Applications/$(APP).app"

## Create the local signing certificate. Run once per machine.
## Ad-hoc signing would change the binary hash every build, and macOS keys the
## Accessibility grant to bundle id plus signature, so the grant would drop on
## every rebuild. A fixed certificate keeps the designated requirement stable.
identity:
	@if security find-certificate -c "$(IDENTITY)" >/dev/null 2>&1; then \
		echo "'$(IDENTITY)' already exists, nothing to do."; \
	else \
		tmp=$$(mktemp -d); \
		openssl req -x509 -newkey rsa:2048 -nodes -days 3650 \
			-keyout $$tmp/k.pem -out $$tmp/c.pem \
			-subj "/CN=$(IDENTITY)/O=Nitpick/C=IN" \
			-addext "basicConstraints=critical,CA:false" \
			-addext "keyUsage=critical,digitalSignature" \
			-addext "extendedKeyUsage=critical,codeSigning" 2>/dev/null; \
		openssl pkcs12 -export -inkey $$tmp/k.pem -in $$tmp/c.pem \
			-out $$tmp/i.p12 -passout pass:nitpickdev -name "$(IDENTITY)" 2>/dev/null; \
		security import $$tmp/i.p12 -k "$$HOME/Library/Keychains/login.keychain-db" \
			-P nitpickdev -T /usr/bin/codesign -T /usr/bin/security; \
		rm -rf $$tmp; \
		echo "Created '$(IDENTITY)'. It is self-signed, so it shows as untrusted."; \
		echo "That is fine: codesign accepts it, and the designated requirement"; \
		echo "keys to the certificate rather than the binary hash."; \
	fi
