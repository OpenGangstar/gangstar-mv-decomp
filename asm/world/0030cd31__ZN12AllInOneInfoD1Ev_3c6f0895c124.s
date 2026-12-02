/* _ZN12AllInOneInfoD1Ev
 * AllInOneInfo::~AllInOneInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49742
 * Address: 0x0030cd31  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneInfo; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49742
 * Status: analysis listing
 */

0030cd30 <_ZN12AllInOneInfoD1Ev>:
  30cd30:	b510      	push	{r4, lr}
  30cd32:	1c04      	adds	r4, r0, #0
  30cd34:	6b40      	ldr	r0, [r0, #52]
  30cd36:	2800      	cmp	r0, #0
  30cd38:	d002      	beq.n	30cd40 <_ZN12AllInOneInfoD1Ev+0x10>
  30cd3a:	6803      	ldr	r3, [r0, #0]
  30cd3c:	685b      	ldr	r3, [r3, #4]
  30cd3e:	4798      	blx	r3
  30cd40:	6b20      	ldr	r0, [r4, #48]
  30cd42:	2300      	movs	r3, #0
  30cd44:	6363      	str	r3, [r4, #52]
  30cd46:	2800      	cmp	r0, #0
  30cd48:	d002      	beq.n	30cd50 <_ZN12AllInOneInfoD1Ev+0x20>
  30cd4a:	6803      	ldr	r3, [r0, #0]
  30cd4c:	685b      	ldr	r3, [r3, #4]
  30cd4e:	4798      	blx	r3
  30cd50:	2300      	movs	r3, #0
  30cd52:	6323      	str	r3, [r4, #48]
  30cd54:	6863      	ldr	r3, [r4, #4]
  30cd56:	681a      	ldr	r2, [r3, #0]
  30cd58:	3a0c      	subs	r2, #12
  30cd5a:	6810      	ldr	r0, [r2, #0]
  30cd5c:	1818      	adds	r0, r3, r0
  30cd5e:	f775 f9c5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30cd62:	68a0      	ldr	r0, [r4, #8]
  30cd64:	2800      	cmp	r0, #0
  30cd66:	d002      	beq.n	30cd6e <_ZN12AllInOneInfoD1Ev+0x3e>
  30cd68:	2100      	movs	r1, #0
  30cd6a:	f774 fb25 	bl	2813b8 <_Z10CustomFreePvi>
  30cd6e:	1c20      	adds	r0, r4, #0
  30cd70:	bd10      	pop	{r4, pc}
