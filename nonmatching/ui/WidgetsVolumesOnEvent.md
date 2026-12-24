# Widgets::Volumes::OnEvent (nonmatching)

Source: [WidgetsVolumesOnEvent.cpp](WidgetsVolumesOnEvent.cpp), a fragment for the `tu-menu-widget` unit.
Adapted from West Coast Hustle's MenuWidget.cpp; every offset and constant is from Miami.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets7Volumes7OnEventERN8RenderFX5EventE` | 0x362c50 | 840 | 760 B, `non_reloc_diff=486` |
| `_ZN12SoundManager4playEibib.clone.0` | 0x362c24 | 44 | 44 B, `non_reloc_diff=0` |

`tryunit --measure` figures; nothing here was linked. The clone's only caller is this function, so it
cannot be selected until OnEvent matches.

The only structural gap is event type 4. Retail computes the slider volume there and clamps it through
references (volume at sp+36, 1.0f at sp+32, 0.0f at sp+28) although nothing reads the result. GCC deletes
the whole computation from this source.

Six candidates were compiled: this one; a string literal instead of the named array; two other clamp
forms (local constants, and an inline helper that takes the volume by reference); min and max returning by
value; and one that stores the volume in the event, which keeps the arithmetic (820 B) but is not what
retail does. This source and the three other clamp forms all gave 760 B and the same difference count; the
string literal gave 752 B.

Next step: find what makes GCC 4.4 treat the clamped volume as live, such as a use that is removed late.

## Reading (r21-d10, 2026-12-24); no new attempt, no proposal

In the event type 4 case, retail even keeps the final store of the clamped value to sp+36 (0x362d76), and the stores of
the constants 1.0f and 0.0f. The tree-level dead code pass therefore considered these stores necessary. The source for
that was not found. Type 5 does not share the variable: its volume is in sl and never in memory.

## Diagnosis r21-d22 (saved form recompiled unchanged, 760 B; still 6 attempts)

This corrects the reading above: the stores of event type 4 also survive the first dead code pass in our build. They vanish because
`phiprop` turns the loads through the clamp references into values, after which no address is taken. `phiprop` leaves such a load
alone if its memory was last written in the block of the PHI. For that, the `0.0f` temporary has to be in the same memory partition
as the others. GCC 4.4 fills partitions in ascending order of score until the estimate is at most 500 operands. In our build it stops
at 425, with exactly `volume` and the two temporaries left out.

If event type 5 uses the same `maximum(minimum(volume, 1.0f), 0.0f)`, there are three more addressable variables, and by
calculation the two temporaries of type 4 go into the partition while type 5 still becomes registers. That is what retail shows. The
proposal is for 0x362c50 (confidence medium). It has not been compiled.
