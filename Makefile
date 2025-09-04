MLTON       := mlton
MLTON_FLAGS :=

EXE         := ./hello
MLB         := $(EXE).mlb
DEP         := $(MLB).d

all: hello

%.mlb.d: %.mlb
	$(SHELL) -ec '$(MLTON) $(MLTON_FLAGS) -stop f $< \
		| sed -e "1i$(<:.mlb=) $@:\\\\" -e "s|.*|  & \\\\|" -e "\$$s| \\\\||" > $@; \
		[ -s $@ ]'

ifneq ($(findstring hello,$(MAKECMDGOALS)),)
  include $(DEP)
endif

hello: $(MLB)
	$(MLTON) $<

clean:
	$(RM) $(EXE)
	$(RM) $(DEP)
