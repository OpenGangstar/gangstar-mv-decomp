/* _ZN10FileStream6UnloadEPv
 * FileStream::Unload(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56263
 * Address: 0x003699f1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56263
 * Status: analysis listing
 */

003699f0 <_ZN10FileStream6UnloadEPv>:
  3699f0:	b510      	push	{r4, lr}
  3699f2:	2100      	movs	r1, #0
  3699f4:	f717 fce0 	bl	2813b8 <_Z10CustomFreePvi>
  3699f8:	bd10      	pop	{r4, pc}
