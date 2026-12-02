/* _ZN9GS3DStuff6unloadEv
 * GS3DStuff::unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66919
 * Address: 0x00291ddd  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66919
 * Status: analysis listing
 */

00291ddc <_ZN9GS3DStuff6unloadEv>:
  291ddc:	b510      	push	{r4, lr}
  291dde:	f7f3 f8dd 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  291de2:	2100      	movs	r1, #0
  291de4:	f0dd fe92 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  291de8:	bd10      	pop	{r4, pc}
