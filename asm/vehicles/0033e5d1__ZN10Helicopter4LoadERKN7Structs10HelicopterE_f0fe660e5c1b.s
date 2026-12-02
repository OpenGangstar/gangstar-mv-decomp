/* _ZN10Helicopter4LoadERKN7Structs10HelicopterE
 * Helicopter::Load(Structs::Helicopter const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51326
 * Address: 0x0033e5d1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51326
 * Status: analysis listing
 */

0033e5d0 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE>:
  33e5d0:	b510      	push	{r4, lr}
  33e5d2:	f00f f905 	bl	34d7e0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  33e5d6:	bd10      	pop	{r4, pc}
