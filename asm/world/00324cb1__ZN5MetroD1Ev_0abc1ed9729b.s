/* _ZN5MetroD1Ev
 * Metro::~Metro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52227
 * Address: 0x00324cb1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52227
 * Status: analysis listing
 */

00324cb0 <_ZN5MetroD1Ev>:
  324cb0:	b510      	push	{r4, lr}
  324cb2:	4b07      	ldr	r3, [pc, #28]	(324cd0 <_ZN5MetroD1Ev+0x20>)
  324cb4:	4a07      	ldr	r2, [pc, #28]	(324cd4 <_ZN5MetroD1Ev+0x24>)
  324cb6:	1c04      	adds	r4, r0, #0
  324cb8:	447b      	add	r3, pc
  324cba:	589a      	ldr	r2, [r3, r2]
  324cbc:	3208      	adds	r2, #8
  324cbe:	6002      	str	r2, [r0, #0]
  324cc0:	f7ff fe04 	bl	3248cc <_ZN5Metro5cleanEv>
  324cc4:	1c20      	adds	r0, r4, #0
  324cc6:	f77d fb2d 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  324cca:	1c20      	adds	r0, r4, #0
  324ccc:	bd10      	pop	{r4, pc}
  324cce:	46c0      	nop			(mov r8, r8)
  324cd0:	0034eecc 	.word	0x0034eecc
  324cd4:	000009bc 	.word	0x000009bc
