/* _ZN6Script6rewindEi
 * Script::rewind(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48772
 * Address: 0x002e7ac1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48772
 * Status: analysis listing
 */

002e7ac0 <_ZN6Script6rewindEi>:
  2e7ac0:	b570      	push	{r4, r5, r6, lr}
  2e7ac2:	1c04      	adds	r4, r0, #0
  2e7ac4:	1c0e      	adds	r6, r1, #0
  2e7ac6:	f7ff ffef 	bl	2e7aa8 <_ZNK6Script5endedEv>
  2e7aca:	2800      	cmp	r0, #0
  2e7acc:	d112      	bne.n	2e7af4 <_ZN6Script6rewindEi+0x34>
  2e7ace:	68a5      	ldr	r5, [r4, #8]
  2e7ad0:	2d00      	cmp	r5, #0
  2e7ad2:	db0f      	blt.n	2e7af4 <_ZN6Script6rewindEi+0x34>
  2e7ad4:	1e6b      	subs	r3, r5, #1
  2e7ad6:	60a3      	str	r3, [r4, #8]
  2e7ad8:	6923      	ldr	r3, [r4, #16]
  2e7ada:	00ad      	lsls	r5, r5, #2
  2e7adc:	5958      	ldr	r0, [r3, r5]
  2e7ade:	6803      	ldr	r3, [r0, #0]
  2e7ae0:	691b      	ldr	r3, [r3, #16]
  2e7ae2:	4798      	blx	r3
  2e7ae4:	6923      	ldr	r3, [r4, #16]
  2e7ae6:	5958      	ldr	r0, [r3, r5]
  2e7ae8:	6803      	ldr	r3, [r0, #0]
  2e7aea:	69db      	ldr	r3, [r3, #28]
  2e7aec:	4798      	blx	r3
  2e7aee:	42b0      	cmp	r0, r6
  2e7af0:	d1ed      	bne.n	2e7ace <_ZN6Script6rewindEi+0xe>
  2e7af2:	bd70      	pop	{r4, r5, r6, pc}
  2e7af4:	1c20      	adds	r0, r4, #0
  2e7af6:	2100      	movs	r1, #0
  2e7af8:	f7ff ffdc 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2e7afc:	e7f9      	b.n	2e7af2 <_ZN6Script6rewindEi+0x32>
