/* _ZN10AnimObject4LoadEv
 * AnimObject::Load()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66060
 * Address: 0x00363019  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66060
 * Status: analysis listing
 */

00363018 <_ZN10AnimObject4LoadEv>:
  363018:	b510      	push	{r4, lr}
  36301a:	f7ff fff9 	bl	363010 <_ZN10AnimObject6UnloadEv>
  36301e:	bd10      	pop	{r4, pc}
