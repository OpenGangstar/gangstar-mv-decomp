/* _ZN12FlyingCamera12updateAnglesEii
 * FlyingCamera::updateAngles(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69084
 * Address: 0x00351f35  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69084
 * Status: analysis listing
 */

00351f34 <_ZN12FlyingCamera12updateAnglesEii>:
  351f34:	b5f0      	push	{r4, r5, r6, r7, lr}
  351f36:	4647      	mov	r7, r8
  351f38:	b480      	push	{r7}
  351f3a:	4688      	mov	r8, r1
  351f3c:	1c04      	adds	r4, r0, #0
  351f3e:	1c16      	adds	r6, r2, #0
  351f40:	f730 fa62 	bl	282408 <_ZN11Application11GetInstanceEv>
  351f44:	4b1a      	ldr	r3, [pc, #104]	(351fb0 <_ZN12FlyingCamera12updateAnglesEii+0x7c>)
  351f46:	58c3      	ldr	r3, [r0, r3]
  351f48:	1c30      	adds	r0, r6, #0
  351f4a:	691a      	ldr	r2, [r3, #16]
  351f4c:	23cc      	movs	r3, #204
  351f4e:	58d3      	ldr	r3, [r2, r3]
  351f50:	3b04      	subs	r3, #4
  351f52:	681d      	ldr	r5, [r3, #0]
  351f54:	f72c ef1c 	blx	27ed90 <_stack+0x1fed90>
  351f58:	1c06      	adds	r6, r0, #0
  351f5a:	68e8      	ldr	r0, [r5, #12]
  351f5c:	f72c ef18 	blx	27ed90 <_stack+0x1fed90>
  351f60:	1c01      	adds	r1, r0, #0
  351f62:	1c30      	adds	r0, r6, #0
  351f64:	f72d e8a6 	blx	27f0b4 <_stack+0x1ff0b4>
  351f68:	4912      	ldr	r1, [pc, #72]	(351fb4 <_ZN12FlyingCamera12updateAnglesEii+0x80>)
  351f6a:	f72d e910 	blx	27f18c <_stack+0x1ff18c>
  351f6e:	1c07      	adds	r7, r0, #0
  351f70:	4640      	mov	r0, r8
  351f72:	f72c ef0e 	blx	27ed90 <_stack+0x1fed90>
  351f76:	1c06      	adds	r6, r0, #0
  351f78:	6928      	ldr	r0, [r5, #16]
  351f7a:	f72c ef0a 	blx	27ed90 <_stack+0x1fed90>
  351f7e:	1c01      	adds	r1, r0, #0
  351f80:	1c30      	adds	r0, r6, #0
  351f82:	f72d e898 	blx	27f0b4 <_stack+0x1ff0b4>
  351f86:	490b      	ldr	r1, [pc, #44]	(351fb4 <_ZN12FlyingCamera12updateAnglesEii+0x80>)
  351f88:	f72d e900 	blx	27f18c <_stack+0x1ff18c>
  351f8c:	490a      	ldr	r1, [pc, #40]	(351fb8 <_ZN12FlyingCamera12updateAnglesEii+0x84>)
  351f8e:	f72d e8fe 	blx	27f18c <_stack+0x1ff18c>
  351f92:	4909      	ldr	r1, [pc, #36]	(351fb8 <_ZN12FlyingCamera12updateAnglesEii+0x84>)
  351f94:	f72d e88e 	blx	27f0b4 <_stack+0x1ff0b4>
  351f98:	4908      	ldr	r1, [pc, #32]	(351fbc <_ZN12FlyingCamera12updateAnglesEii+0x88>)
  351f9a:	67a0      	str	r0, [r4, #120]
  351f9c:	1c38      	adds	r0, r7, #0
  351f9e:	f72d e8f6 	blx	27f18c <_stack+0x1ff18c>
  351fa2:	4905      	ldr	r1, [pc, #20]	(351fb8 <_ZN12FlyingCamera12updateAnglesEii+0x84>)
  351fa4:	f72d e886 	blx	27f0b4 <_stack+0x1ff0b4>
  351fa8:	67e0      	str	r0, [r4, #124]
  351faa:	bc04      	pop	{r2}
  351fac:	4690      	mov	r8, r2
  351fae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351fb0:	000179bc 	.word	0x000179bc
  351fb4:	42c80000 	.word	0x42c80000
  351fb8:	447a0000 	.word	0x447a0000
  351fbc:	c4160000 	.word	0xc4160000
