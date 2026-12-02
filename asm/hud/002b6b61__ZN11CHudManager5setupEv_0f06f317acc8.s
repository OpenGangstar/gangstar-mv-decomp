/* _ZN11CHudManager5setupEv
 * CHudManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65391
 * Address: 0x002b6b61  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65391
 * Status: analysis listing
 */

002b6b60 <_ZN11CHudManager5setupEv>:
  2b6b60:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b6b62:	4c0f      	ldr	r4, [pc, #60]	(2b6ba0 <_ZN11CHudManager5setupEv+0x40>)
  2b6b64:	4d0f      	ldr	r5, [pc, #60]	(2b6ba4 <_ZN11CHudManager5setupEv+0x44>)
  2b6b66:	447c      	add	r4, pc
  2b6b68:	1966      	adds	r6, r4, r5
  2b6b6a:	6833      	ldr	r3, [r6, #0]
  2b6b6c:	07da      	lsls	r2, r3, #31
  2b6b6e:	d502      	bpl.n	2b6b76 <_ZN11CHudManager5setupEv+0x16>
  2b6b70:	1964      	adds	r4, r4, r5
  2b6b72:	1d20      	adds	r0, r4, #4
  2b6b74:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b6b76:	1c30      	adds	r0, r6, #0
  2b6b78:	f7c8 e84a 	blx	27ec10 <_stack+0x1fec10>
  2b6b7c:	2800      	cmp	r0, #0
  2b6b7e:	d0f7      	beq.n	2b6b70 <_ZN11CHudManager5setupEv+0x10>
  2b6b80:	1d37      	adds	r7, r6, #4
  2b6b82:	1c38      	adds	r0, r7, #0
  2b6b84:	f7ff ff8e 	bl	2b6aa4 <_ZN11CHudManagerC1Ev>
  2b6b88:	1c30      	adds	r0, r6, #0
  2b6b8a:	f7c8 e962 	blx	27ee50 <_stack+0x1fee50>
  2b6b8e:	4b06      	ldr	r3, [pc, #24]	(2b6ba8 <_ZN11CHudManager5setupEv+0x48>)
  2b6b90:	1c38      	adds	r0, r7, #0
  2b6b92:	58e1      	ldr	r1, [r4, r3]
  2b6b94:	4b05      	ldr	r3, [pc, #20]	(2b6bac <_ZN11CHudManager5setupEv+0x4c>)
  2b6b96:	58e2      	ldr	r2, [r4, r3]
  2b6b98:	f7c7 ee54 	blx	27e844 <_stack+0x1fe844>
  2b6b9c:	e7e8      	b.n	2b6b70 <_ZN11CHudManager5setupEv+0x10>
  2b6b9e:	46c0      	nop			(mov r8, r8)
  2b6ba0:	003bd01e 	.word	0x003bd01e
  2b6ba4:	00431348 	.word	0x00431348
  2b6ba8:	00001c78 	.word	0x00001c78
  2b6bac:	00001220 	.word	0x00001220
