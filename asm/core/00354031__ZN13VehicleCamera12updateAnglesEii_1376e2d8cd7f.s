/* _ZN13VehicleCamera12updateAnglesEii
 * VehicleCamera::updateAngles(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58940
 * Address: 0x00354031  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58940
 * Status: analysis listing
 */

00354030 <_ZN13VehicleCamera12updateAnglesEii>:
  354030:	b5f0      	push	{r4, r5, r6, r7, lr}
  354032:	4647      	mov	r7, r8
  354034:	b480      	push	{r7}
  354036:	4688      	mov	r8, r1
  354038:	1c04      	adds	r4, r0, #0
  35403a:	1c16      	adds	r6, r2, #0
  35403c:	f72e f9e4 	bl	282408 <_ZN11Application11GetInstanceEv>
  354040:	4b1a      	ldr	r3, [pc, #104]	(3540ac <_ZN13VehicleCamera12updateAnglesEii+0x7c>)
  354042:	58c3      	ldr	r3, [r0, r3]
  354044:	1c30      	adds	r0, r6, #0
  354046:	691a      	ldr	r2, [r3, #16]
  354048:	23cc      	movs	r3, #204
  35404a:	58d3      	ldr	r3, [r2, r3]
  35404c:	3b04      	subs	r3, #4
  35404e:	681d      	ldr	r5, [r3, #0]
  354050:	f72a ee9e 	blx	27ed90 <_stack+0x1fed90>
  354054:	1c06      	adds	r6, r0, #0
  354056:	68e8      	ldr	r0, [r5, #12]
  354058:	f72a ee9a 	blx	27ed90 <_stack+0x1fed90>
  35405c:	1c01      	adds	r1, r0, #0
  35405e:	1c30      	adds	r0, r6, #0
  354060:	f72b e828 	blx	27f0b4 <_stack+0x1ff0b4>
  354064:	4912      	ldr	r1, [pc, #72]	(3540b0 <_ZN13VehicleCamera12updateAnglesEii+0x80>)
  354066:	f72b e892 	blx	27f18c <_stack+0x1ff18c>
  35406a:	1c07      	adds	r7, r0, #0
  35406c:	4640      	mov	r0, r8
  35406e:	f72a ee90 	blx	27ed90 <_stack+0x1fed90>
  354072:	1c06      	adds	r6, r0, #0
  354074:	6928      	ldr	r0, [r5, #16]
  354076:	f72a ee8c 	blx	27ed90 <_stack+0x1fed90>
  35407a:	1c01      	adds	r1, r0, #0
  35407c:	1c30      	adds	r0, r6, #0
  35407e:	f72b e81a 	blx	27f0b4 <_stack+0x1ff0b4>
  354082:	490b      	ldr	r1, [pc, #44]	(3540b0 <_ZN13VehicleCamera12updateAnglesEii+0x80>)
  354084:	f72b e882 	blx	27f18c <_stack+0x1ff18c>
  354088:	490a      	ldr	r1, [pc, #40]	(3540b4 <_ZN13VehicleCamera12updateAnglesEii+0x84>)
  35408a:	f72b e880 	blx	27f18c <_stack+0x1ff18c>
  35408e:	4909      	ldr	r1, [pc, #36]	(3540b4 <_ZN13VehicleCamera12updateAnglesEii+0x84>)
  354090:	f72b e810 	blx	27f0b4 <_stack+0x1ff0b4>
  354094:	4908      	ldr	r1, [pc, #32]	(3540b8 <_ZN13VehicleCamera12updateAnglesEii+0x88>)
  354096:	6520      	str	r0, [r4, #80]
  354098:	1c38      	adds	r0, r7, #0
  35409a:	f72b e878 	blx	27f18c <_stack+0x1ff18c>
  35409e:	4905      	ldr	r1, [pc, #20]	(3540b4 <_ZN13VehicleCamera12updateAnglesEii+0x84>)
  3540a0:	f72b e808 	blx	27f0b4 <_stack+0x1ff0b4>
  3540a4:	6560      	str	r0, [r4, #84]
  3540a6:	bc04      	pop	{r2}
  3540a8:	4690      	mov	r8, r2
  3540aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3540ac:	000179bc 	.word	0x000179bc
  3540b0:	42c80000 	.word	0x42c80000
  3540b4:	447a0000 	.word	0x447a0000
  3540b8:	c4160000 	.word	0xc4160000
