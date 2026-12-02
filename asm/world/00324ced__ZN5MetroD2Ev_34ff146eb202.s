/* _ZN5MetroD2Ev
 * Metro::~Metro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56493
 * Address: 0x00324ced  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56493
 * Status: analysis listing
 */

00324cec <_ZN5MetroD2Ev>:
  324cec:	b510      	push	{r4, lr}
  324cee:	4b07      	ldr	r3, [pc, #28]	(324d0c <_ZN5MetroD2Ev+0x20>)
  324cf0:	4a07      	ldr	r2, [pc, #28]	(324d10 <_ZN5MetroD2Ev+0x24>)
  324cf2:	1c04      	adds	r4, r0, #0
  324cf4:	447b      	add	r3, pc
  324cf6:	589a      	ldr	r2, [r3, r2]
  324cf8:	3208      	adds	r2, #8
  324cfa:	6002      	str	r2, [r0, #0]
  324cfc:	f7ff fde6 	bl	3248cc <_ZN5Metro5cleanEv>
  324d00:	1c20      	adds	r0, r4, #0
  324d02:	f77d fb0f 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  324d06:	1c20      	adds	r0, r4, #0
  324d08:	bd10      	pop	{r4, pc}
  324d0a:	46c0      	nop			(mov r8, r8)
  324d0c:	0034ee90 	.word	0x0034ee90
  324d10:	000009bc 	.word	0x000009bc
