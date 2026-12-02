/* _ZN13VirtualButton6updateEd
 * VirtualButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71344
 * Address: 0x002bf9c9  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71344
 * Status: analysis listing
 */

002bf9c8 <_ZN13VirtualButton6updateEd>:
  2bf9c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bf9ca:	4647      	mov	r7, r8
  2bf9cc:	b480      	push	{r7}
  2bf9ce:	b086      	sub	sp, #24
  2bf9d0:	1c04      	adds	r4, r0, #0
  2bf9d2:	f7c2 fd19 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bf9d6:	2300      	movs	r3, #0
  2bf9d8:	a905      	add	r1, sp, #20
  2bf9da:	aa04      	add	r2, sp, #16
  2bf9dc:	9305      	str	r3, [sp, #20]
  2bf9de:	9304      	str	r3, [sp, #16]
  2bf9e0:	4d23      	ldr	r5, [pc, #140]	(2bfa70 <_ZN13VirtualButton6updateEd+0xa8>)
  2bf9e2:	f7c3 fe81 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2bf9e6:	68e3      	ldr	r3, [r4, #12]
  2bf9e8:	447d      	add	r5, pc
  2bf9ea:	07da      	lsls	r2, r3, #31
  2bf9ec:	d530      	bpl.n	2bfa50 <_ZN13VirtualButton6updateEd+0x88>
  2bf9ee:	4b21      	ldr	r3, [pc, #132]	(2bfa74 <_ZN13VirtualButton6updateEd+0xac>)
  2bf9f0:	9f05      	ldr	r7, [sp, #20]
  2bf9f2:	6921      	ldr	r1, [r4, #16]
  2bf9f4:	58eb      	ldr	r3, [r5, r3]
  2bf9f6:	1c38      	adds	r0, r7, #0
  2bf9f8:	466d      	mov	r5, sp
  2bf9fa:	681e      	ldr	r6, [r3, #0]
  2bf9fc:	f7bf ebc6 	blx	27f18c <_stack+0x1ff18c>
  2bfa00:	9b04      	ldr	r3, [sp, #16]
  2bfa02:	6961      	ldr	r1, [r4, #20]
  2bfa04:	9000      	str	r0, [sp, #0]
  2bfa06:	1c18      	adds	r0, r3, #0
  2bfa08:	4698      	mov	r8, r3
  2bfa0a:	f7bf ebc0 	blx	27f18c <_stack+0x1ff18c>
  2bfa0e:	69a1      	ldr	r1, [r4, #24]
  2bfa10:	6068      	str	r0, [r5, #4]
  2bfa12:	1c38      	adds	r0, r7, #0
  2bfa14:	f7bf ebba 	blx	27f18c <_stack+0x1ff18c>
  2bfa18:	69e1      	ldr	r1, [r4, #28]
  2bfa1a:	60a8      	str	r0, [r5, #8]
  2bfa1c:	4640      	mov	r0, r8
  2bfa1e:	f7bf ebb6 	blx	27f18c <_stack+0x1ff18c>
  2bfa22:	60e8      	str	r0, [r5, #12]
  2bfa24:	6833      	ldr	r3, [r6, #0]
  2bfa26:	4669      	mov	r1, sp
  2bfa28:	1c30      	adds	r0, r6, #0
  2bfa2a:	6b9b      	ldr	r3, [r3, #56]
  2bfa2c:	4798      	blx	r3
  2bfa2e:	1c01      	adds	r1, r0, #0
  2bfa30:	1c42      	adds	r2, r0, #1
  2bfa32:	d011      	beq.n	2bfa58 <_ZN13VirtualButton6updateEd+0x90>
  2bfa34:	6823      	ldr	r3, [r4, #0]
  2bfa36:	1c20      	adds	r0, r4, #0
  2bfa38:	6a9b      	ldr	r3, [r3, #40]
  2bfa3a:	4798      	blx	r3
  2bfa3c:	6833      	ldr	r3, [r6, #0]
  2bfa3e:	1c30      	adds	r0, r6, #0
  2bfa40:	4669      	mov	r1, sp
  2bfa42:	6bdb      	ldr	r3, [r3, #60]
  2bfa44:	4798      	blx	r3
  2bfa46:	3001      	adds	r0, #1
  2bfa48:	1e43      	subs	r3, r0, #1
  2bfa4a:	4198      	sbcs	r0, r3
  2bfa4c:	2328      	movs	r3, #40
  2bfa4e:	54e0      	strb	r0, [r4, r3]
  2bfa50:	b006      	add	sp, #24
  2bfa52:	bc04      	pop	{r2}
  2bfa54:	4690      	mov	r8, r2
  2bfa56:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bfa58:	6823      	ldr	r3, [r4, #0]
  2bfa5a:	1c20      	adds	r0, r4, #0
  2bfa5c:	6b1b      	ldr	r3, [r3, #48]
  2bfa5e:	4798      	blx	r3
  2bfa60:	2800      	cmp	r0, #0
  2bfa62:	d0eb      	beq.n	2bfa3c <_ZN13VirtualButton6updateEd+0x74>
  2bfa64:	6823      	ldr	r3, [r4, #0]
  2bfa66:	1c20      	adds	r0, r4, #0
  2bfa68:	6adb      	ldr	r3, [r3, #44]
  2bfa6a:	4798      	blx	r3
  2bfa6c:	e7e6      	b.n	2bfa3c <_ZN13VirtualButton6updateEd+0x74>
  2bfa6e:	46c0      	nop			(mov r8, r8)
  2bfa70:	003b419c 	.word	0x003b419c
  2bfa74:	00000554 	.word	0x00000554
