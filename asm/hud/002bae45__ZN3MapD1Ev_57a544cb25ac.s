/* _ZN3MapD1Ev
 * Map::~Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57293
 * Address: 0x002bae45  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57293
 * Status: analysis listing
 */

002bae44 <_ZN3MapD1Ev>:
  2bae44:	b570      	push	{r4, r5, r6, lr}
  2bae46:	4d0a      	ldr	r5, [pc, #40]	(2bae70 <_ZN3MapD1Ev+0x2c>)
  2bae48:	1c04      	adds	r4, r0, #0
  2bae4a:	f7ff ff5f 	bl	2bad0c <_ZN3Map5cleanEv>
  2bae4e:	4b09      	ldr	r3, [pc, #36]	(2bae74 <_ZN3MapD1Ev+0x30>)
  2bae50:	447d      	add	r5, pc
  2bae52:	2200      	movs	r2, #0
  2bae54:	58eb      	ldr	r3, [r5, r3]
  2bae56:	1c20      	adds	r0, r4, #0
  2bae58:	304c      	adds	r0, #76
  2bae5a:	601a      	str	r2, [r3, #0]
  2bae5c:	f7c8 feb2 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bae60:	6820      	ldr	r0, [r4, #0]
  2bae62:	2800      	cmp	r0, #0
  2bae64:	d001      	beq.n	2bae6a <_ZN3MapD1Ev+0x26>
  2bae66:	f7c7 f941 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bae6a:	1c20      	adds	r0, r4, #0
  2bae6c:	bd70      	pop	{r4, r5, r6, pc}
  2bae6e:	46c0      	nop			(mov r8, r8)
  2bae70:	003b8d34 	.word	0x003b8d34
  2bae74:	00000a4c 	.word	0x00000a4c
