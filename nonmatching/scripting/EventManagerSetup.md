# EventManager::setup (0x370998, 80 B): blocked by a tool limitation

Source: `EventManagerSetup.cpp` (unit `event-manager-setup`, GOT generic,
flags + `-fno-data-sections`, removed from config).

Code is a function-local `static EventManager instance` with a guard.
Retail places guard and instance in one .bss anchor block (guard +0,
instance +4), which needs `-fno-data-sections`; with it, `tryunit
--measure` reports obj_size 80, non_reloc_diff 0.

`got_generic suggest` then fails: `ValueError: .bss is NOBITS and has no
file contents` (got_generic.py line 963 reads local data with
`retail.read_at`). got_generic v2 has no local .bss support. Recheck when
the tool supports local .bss, or whether removing -fdata-sections is
acceptable for this unit.
