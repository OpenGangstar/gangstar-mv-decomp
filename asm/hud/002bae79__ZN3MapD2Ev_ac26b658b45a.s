/* _ZN3MapD2Ev
 * Map::~Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51943
 * Address: 0x002bae79  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51943
 * Status: analysis listing
 */

002bae78 <_ZN3MapD2Ev>:
  2bae78:	b570      	push	{r4, r5, r6, lr}
  2bae7a:	4d0a      	ldr	r5, [pc, #40]	(2baea4 <_ZN3MapD2Ev+0x2c>)
  2bae7c:	1c04      	adds	r4, r0, #0
  2bae7e:	f7ff ff45 	bl	2bad0c <_ZN3Map5cleanEv>
  2bae82:	4b09      	ldr	r3, [pc, #36]	(2baea8 <_ZN3MapD2Ev+0x30>)
  2bae84:	447d      	add	r5, pc
  2bae86:	2200      	movs	r2, #0
  2bae88:	58eb      	ldr	r3, [r5, r3]
  2bae8a:	1c20      	adds	r0, r4, #0
  2bae8c:	304c      	adds	r0, #76
  2bae8e:	601a      	str	r2, [r3, #0]
  2bae90:	f7c8 fe98 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bae94:	6820      	ldr	r0, [r4, #0]
  2bae96:	2800      	cmp	r0, #0
  2bae98:	d001      	beq.n	2bae9e <_ZN3MapD2Ev+0x26>
  2bae9a:	f7c7 f927 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bae9e:	1c20      	adds	r0, r4, #0
  2baea0:	bd70      	pop	{r4, r5, r6, pc}
  2baea2:	46c0      	nop			(mov r8, r8)
  2baea4:	003b8d00 	.word	0x003b8d00
  2baea8:	00000a4c 	.word	0x00000a4c
