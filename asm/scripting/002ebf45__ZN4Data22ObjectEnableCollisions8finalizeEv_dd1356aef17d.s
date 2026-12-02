/* _ZN4Data22ObjectEnableCollisions8finalizeEv
 * Data::ObjectEnableCollisions::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57579
 * Address: 0x002ebf45  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57579
 * Status: analysis listing
 */

002ebf44 <_ZN4Data22ObjectEnableCollisions8finalizeEv>:
  2ebf44:	b510      	push	{r4, lr}
  2ebf46:	1c04      	adds	r4, r0, #0
  2ebf48:	68c0      	ldr	r0, [r0, #12]
  2ebf4a:	2800      	cmp	r0, #0
  2ebf4c:	d004      	beq.n	2ebf58 <_ZN4Data22ObjectEnableCollisions8finalizeEv+0x14>
  2ebf4e:	f795 fa63 	bl	281418 <_ZdaPv>
  2ebf52:	2300      	movs	r3, #0
  2ebf54:	60e3      	str	r3, [r4, #12]
  2ebf56:	60a3      	str	r3, [r4, #8]
  2ebf58:	bd10      	pop	{r4, pc}
