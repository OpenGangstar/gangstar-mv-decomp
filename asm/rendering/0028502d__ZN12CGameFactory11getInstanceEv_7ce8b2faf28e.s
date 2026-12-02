/* _ZN12CGameFactory11getInstanceEv
 * CGameFactory::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54964
 * Address: 0x0028502d  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54964
 * Status: analysis listing
 */

0028502c <_ZN12CGameFactory11getInstanceEv>:
  28502c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28502e:	4c10      	ldr	r4, [pc, #64]	(285070 <_ZN12CGameFactory11getInstanceEv+0x44>)
  285030:	4b10      	ldr	r3, [pc, #64]	(285074 <_ZN12CGameFactory11getInstanceEv+0x48>)
  285032:	447c      	add	r4, pc
  285034:	58e5      	ldr	r5, [r4, r3]
  285036:	682b      	ldr	r3, [r5, #0]
  285038:	07da      	lsls	r2, r3, #31
  28503a:	d502      	bpl.n	285042 <_ZN12CGameFactory11getInstanceEv+0x16>
  28503c:	4e0e      	ldr	r6, [pc, #56]	(285078 <_ZN12CGameFactory11getInstanceEv+0x4c>)
  28503e:	59a0      	ldr	r0, [r4, r6]
  285040:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  285042:	1c28      	adds	r0, r5, #0
  285044:	f7f9 ede4 	blx	27ec10 <_stack+0x1fec10>
  285048:	2800      	cmp	r0, #0
  28504a:	d0f7      	beq.n	28503c <_ZN12CGameFactory11getInstanceEv+0x10>
  28504c:	4b0b      	ldr	r3, [pc, #44]	(28507c <_ZN12CGameFactory11getInstanceEv+0x50>)
  28504e:	4e0a      	ldr	r6, [pc, #40]	(285078 <_ZN12CGameFactory11getInstanceEv+0x4c>)
  285050:	1c28      	adds	r0, r5, #0
  285052:	58e3      	ldr	r3, [r4, r3]
  285054:	59a7      	ldr	r7, [r4, r6]
  285056:	3308      	adds	r3, #8
  285058:	603b      	str	r3, [r7, #0]
  28505a:	f7f9 eefa 	blx	27ee50 <_stack+0x1fee50>
  28505e:	4b08      	ldr	r3, [pc, #32]	(285080 <_ZN12CGameFactory11getInstanceEv+0x54>)
  285060:	1c38      	adds	r0, r7, #0
  285062:	58e1      	ldr	r1, [r4, r3]
  285064:	4b07      	ldr	r3, [pc, #28]	(285084 <_ZN12CGameFactory11getInstanceEv+0x58>)
  285066:	58e2      	ldr	r2, [r4, r3]
  285068:	f7f9 ebec 	blx	27e844 <_stack+0x1fe844>
  28506c:	e7e7      	b.n	28503e <_ZN12CGameFactory11getInstanceEv+0x12>
  28506e:	46c0      	nop			(mov r8, r8)
  285070:	003eeb52 	.word	0x003eeb52
  285074:	000027c0 	.word	0x000027c0
  285078:	00003354 	.word	0x00003354
  28507c:	00001954 	.word	0x00001954
  285080:	00002558 	.word	0x00002558
  285084:	00001220 	.word	0x00001220
