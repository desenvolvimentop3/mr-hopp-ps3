.SUFFIXES:
ifeq ($(strip $(PSL1GHT)),)
$(error "Please set PSL1GHT in your environment. export PSL1GHT=<path to>/psl1ght")
endif

include $(PSL1GHT)/ppu_rules

TARGET:=mr_hopp_ps3
BUILD:=build
SOURCES:=source
INCLUDES:=include
DATA:=data

TITLE:=Mr. Hopps Playhouse PS3
APPID:=MRHOPP001
CONTENTID:=UP0001-$(APPID)_00-0000000000000000

CFLAGS=-g -O2 -Wall -mcpu=cell $(MACHDEP) $(INCLUDE)
CXXFLAGS=$(CFLAGS)
LDFLAGS=$(MACHDEP) -Wl,-Map,$(notdir $@).map
LIBS:=-lrsx -lgcm_sys -lnet -lio -lsysutil -lsysmodule -lm

ifneq ($(BUILD),$(notdir $(CURDIR)))

export OUTPUT:=$(CURDIR)/$(TARGET)
export VPATH:=$(foreach dir,$(SOURCES),$(CURDIR)/$(dir)) \
$(foreach dir,$(DATA),$(CURDIR)/$(dir))
export DEPSDIR:=$(CURDIR)/$(BUILD)

CFILES:=$(foreach dir,$(SOURCES),$(notdir $(wildcard $(dir)/*.c)))
BINFILES:=$(foreach dir,$(DATA),$(notdir $(wildcard $(dir)/*.*)))

export OFILES:=$(addsuffix .o,$(BINFILES)) $(CFILES:.c=.o)
export INCLUDE:=$(foreach dir,$(INCLUDES),-I$(CURDIR)/$(dir)) \
$(foreach dir,$(LIBDIRS),-I$(dir)/include) \
-I$(CURDIR)/$(BUILD)
export LIBPATHS:=$(foreach dir,$(LIBDIRS),-L$(dir)/lib)

.PHONY: $(BUILD) clean pkg

$(BUILD):
@[ -d $@ ] || mkdir -p $@
@$(MAKE) --no-print-directory -C $(BUILD) -f $(CURDIR)/Makefile

pkg: $(BUILD)
@make_self_npdrm $(TARGET).elf EBOOT.BIN $(CONTENTID)
@mkdir -p pkg/USRDIR
@cp EBOOT.BIN pkg/USRDIR/
@sfo.py --title "$(TITLE)" --appid "$(APPID)" -f $(PSL1GHT)/bin/sfo.xml pkg/PARAM.SFO
@pkg.py --contentid $(CONTENTID) pkg/ $(TARGET).pkg

clean:
@rm -fr $(BUILD) $(TARGET).elf $(TARGET).self EBOOT.BIN pkg $(TARGET).pkg

else

DEPENDS:=$(OFILES:.o=.d)
$(OUTPUT).elf: $(OFILES)
-include $(DEPENDS)

endif
