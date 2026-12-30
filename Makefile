CUMIN := ../cumin

build:
	cd $(CUMIN) && wasm-pack build --target web
	echo "export const Version = 'v$$(sed -n 's/^version = "\(.*\)"/\1/p' $(CUMIN)/Cargo.toml)';" > src/version.ts
	npm run build
	rm -rf docs/build
	cp -r public/build docs/build
	cp $(CUMIN)/pkg/cumin_bg.wasm docs/build/

serve:
	python3 -m http.server -b 0.0.0.0 -d docs/ 5000

test:
	npm run check
