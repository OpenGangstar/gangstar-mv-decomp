/* _ZN3Map12FreeInstanceEv
 * Map::FreeInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67910
 * Address: 0x002baead  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67910
 * Status: analysis listing
 */

002baeac <_ZN3Map12FreeInstanceEv>:
  2baeac:	b570      	push	{r4, r5, r6, lr}
  2baeae:	4c08      	ldr	r4, [pc, #32]	(2baed0 <_ZN3Map12FreeInstanceEv+0x24>)
  2baeb0:	4e08      	ldr	r6, [pc, #32]	(2baed4 <_ZN3Map12FreeInstanceEv+0x28>)
  2baeb2:	447c      	add	r4, pc
  2baeb4:	59a3      	ldr	r3, [r4, r6]
  2baeb6:	681d      	ldr	r5, [r3, #0]
  2baeb8:	2d00      	cmp	r5, #0
  2baeba:	d005      	beq.n	2baec8 <_ZN3Map12FreeInstanceEv+0x1c>
  2baebc:	1c28      	adds	r0, r5, #0
  2baebe:	f7ff ffc1 	bl	2bae44 <_ZN3MapD1Ev>
  2baec2:	1c28      	adds	r0, r5, #0
  2baec4:	f7c6 faae 	bl	281424 <_ZdlPv>
  2baec8:	59a3      	ldr	r3, [r4, r6]
  2baeca:	2200      	movs	r2, #0
  2baecc:	601a      	str	r2, [r3, #0]
  2baece:	bd70      	pop	{r4, r5, r6, pc}
  2baed0:	003b8cd2 	.word	0x003b8cd2
  2baed4:	00000a4c 	.word	0x00000a4c
