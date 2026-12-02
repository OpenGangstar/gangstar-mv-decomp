/* _ZN4Data4Prop8finalizeEv
 * Data::Prop::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47754
 * Address: 0x00307709  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:Prop:Data::Prop
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47754
 * Status: analysis listing
 */

00307708 <_ZN4Data4Prop8finalizeEv>:
  307708:	b510      	push	{r4, lr}
  30770a:	1c04      	adds	r4, r0, #0
  30770c:	6880      	ldr	r0, [r0, #8]
  30770e:	2800      	cmp	r0, #0
  307710:	d004      	beq.n	30771c <_ZN4Data4Prop8finalizeEv+0x14>
  307712:	f779 fe81 	bl	281418 <_ZdaPv>
  307716:	2300      	movs	r3, #0
  307718:	60a3      	str	r3, [r4, #8]
  30771a:	6063      	str	r3, [r4, #4]
  30771c:	6920      	ldr	r0, [r4, #16]
  30771e:	2800      	cmp	r0, #0
  307720:	d004      	beq.n	30772c <_ZN4Data4Prop8finalizeEv+0x24>
  307722:	f779 fe79 	bl	281418 <_ZdaPv>
  307726:	2300      	movs	r3, #0
  307728:	6123      	str	r3, [r4, #16]
  30772a:	60e3      	str	r3, [r4, #12]
  30772c:	69a0      	ldr	r0, [r4, #24]
  30772e:	2800      	cmp	r0, #0
  307730:	d004      	beq.n	30773c <_ZN4Data4Prop8finalizeEv+0x34>
  307732:	f779 fe71 	bl	281418 <_ZdaPv>
  307736:	2300      	movs	r3, #0
  307738:	61a3      	str	r3, [r4, #24]
  30773a:	6163      	str	r3, [r4, #20]
  30773c:	bd10      	pop	{r4, pc}
