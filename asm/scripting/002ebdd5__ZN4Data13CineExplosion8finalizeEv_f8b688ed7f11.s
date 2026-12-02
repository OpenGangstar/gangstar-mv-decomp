/* _ZN4Data13CineExplosion8finalizeEv
 * Data::CineExplosion::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64648
 * Address: 0x002ebdd5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineExplosion
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64648
 * Status: analysis listing
 */

002ebdd4 <_ZN4Data13CineExplosion8finalizeEv>:
  2ebdd4:	b510      	push	{r4, lr}
  2ebdd6:	1c04      	adds	r4, r0, #0
  2ebdd8:	68c0      	ldr	r0, [r0, #12]
  2ebdda:	2800      	cmp	r0, #0
  2ebddc:	d004      	beq.n	2ebde8 <_ZN4Data13CineExplosion8finalizeEv+0x14>
  2ebdde:	f795 fb1b 	bl	281418 <_ZdaPv>
  2ebde2:	2300      	movs	r3, #0
  2ebde4:	60e3      	str	r3, [r4, #12]
  2ebde6:	60a3      	str	r3, [r4, #8]
  2ebde8:	bd10      	pop	{r4, pc}
