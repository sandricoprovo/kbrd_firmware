.PHONY: git-submodule, qmk-clean, qmk-init, qmk-compile, qmk-flash, qmk-init-all, qmk-compile-all, vial-qmk-clean, vial-qmk-init, vial-qmk-compile, vial-qmk-flash, vial-qmk-init-all, vial-qmk-compile-all, update-all, qmk-compile-crkbd-sandricoprovo

KB := crkbd
KR := rev4_1/standard
KM := default

git-submodule:
	git submodule update --remote
	git submodule update --init --recursive

qmk-clean:
	rm -rf qmk/keyboards/tmp
	cd qmk; qmk clean

qmk-init:
	$(eval KB := ${kb})
	rm -f qmk/keyboards/tmp/${KB}
	mkdir -p qmk/keyboards/tmp
	ln -s $(shell pwd)/keyboards/${KB}/qmk qmk/keyboards/tmp/${KB}
	mkdir -p keyboards/${KB}/qmk/.build

qmk-compile:
	$(eval KB := ${kb})
	$(eval KR := ${kr})
	$(eval KM := ${km})
	$(eval FILE := $(shell echo "${kb}_${kr}_${km}" | sed 's/\//_/'))
	cd qmk; qmk compile -kb tmp/${KB}/${KR} -km ${KM}
	cp qmk/.build/tmp_${FILE}.hex keyboards/${KB}/qmk/.build/${FILE}.hex | true
	cp qmk/.build/tmp_${FILE}.uf2 keyboards/${KB}/qmk/.build/${FILE}.uf2 | true

qmk-flash:
	$(eval KB := ${kb})
	$(eval KR := ${kr})
	$(eval KM := ${km})
	cd qmk; qmk flash -kb tmp/${KB}/${KR} -km ${KM}

qmk-init-all:
	kb=crkbd make qmk-init
	kb=cornelius make qmk-init
	kb=lskbd make qmk-init

qmk-compile-all:
	kb=crkbd kr=rev1 km=via make qmk-compile
	kb=crkbd kr=rev4_0/standard km=via make qmk-compile
	kb=crkbd kr=rev4_0/mini km=via make qmk-compile
	kb=crkbd kr=rev4_1/standard km=via make qmk-compile
	kb=crkbd kr=rev4_1/mini km=via make qmk-compile
	kb=cornelius kr=rev1 km=via make qmk-compile
	kb=cornelius kr=rev2 km=via make qmk-compile
	kb=lskbd kr=rev1 km=via make qmk-compile

qmk-compile-crkbd-sandricoprovo:
	make qmk-clean && kb=crkbd make qmk-init && kb=crkbd kr=rev4_1/standard km=sandricoprovo make qmk-compile

vial-qmk-clean:
	rm -rf vial/keyboards/tmp
	cd vial; qmk clean

vial-qmk-init:
	$(eval KB := ${kb})
	rm -rf vial/keyboards/tmp/${KB}
	mkdir -p vial/keyboards/tmp/${KB}
	cp -r $(shell pwd)/keyboards/${KB}/qmk/* vial/keyboards/tmp/${KB}
	rm -rf vial/keyboards/tmp/${KB}/keymaps
	ln -s $(shell pwd)/keyboards/${KB}/vial/keymaps vial/keyboards/tmp/${KB}/keymaps
	mkdir -p keyboards/${KB}/vial/.build

vial-qmk-compile:
	$(eval KB := ${kb})
	$(eval KR := ${kr})
	$(eval KM := ${km})
	$(eval FILE := $(shell echo "${kb}_${kr}_${km}" | sed 's/\//_/'))
	cd vial; qmk compile -e CONVERT_TO=promicro_rp2040 -kb tmp/${KB}/${KR} -km ${KM}
	cp vial/.build/tmp_${FILE}.hex keyboards/${KB}/vial/.build/${FILE}.hex | true
	cp vial/.build/tmp_${FILE}.uf2 keyboards/${KB}/vial/.build/${FILE}.uf2 | true

vial-qmk-flash:
	$(eval KB := ${kb})
	$(eval KR := ${kr})
	$(eval KM := ${km})
	cd vial; qmk flash -kb tmp/${KB}/${KR} -km ${KM}

vial-qmk-init-all:
	kb=crkbd make vial-qmk-init
	kb=cornelius make vial-qmk-init
	kb=lskbd make vial-qmk-init

vial-qmk-compile-all:
	kb=crkbd kr=rev4_0/standard km=vial make vial-qmk-compile
	kb=crkbd kr=rev4_0/mini km=vial_mini make vial-qmk-compile
	kb=crkbd kr=rev4_1/standard km=vial make vial-qmk-compile
	kb=crkbd kr=rev4_1/mini km=vial_mini make vial-qmk-compile
	kb=cornelius kr=rev2 km=vial make vial-qmk-compile
	kb=lskbd kr=rev1 km=vial make vial-qmk-compile

update-all:
	make git-submodule
	make qmk-clean
	make qmk-init-all
	make qmk-compile-all
	make vial-qmk-clean
	make vial-qmk-init-all
	make vial-qmk-compile-all