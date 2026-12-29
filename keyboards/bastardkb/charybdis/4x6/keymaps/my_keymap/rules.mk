VIA_ENABLE = yes
CAPS_WORD_ENABLE = yes
REPEAT_KEY_ENABLE = yes
LAYER_LOCK_ENABLE = yes

# The Argos module stores the global tapping term but its get_tapping_term()
# ignores it. Rename that function so keymap.c can provide a working one.
%/argos_tapdance.o: FILE_SPECIFIC_CFLAGS += -Dget_tapping_term=argos_unused_get_tapping_term
