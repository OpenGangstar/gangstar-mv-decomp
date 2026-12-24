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
