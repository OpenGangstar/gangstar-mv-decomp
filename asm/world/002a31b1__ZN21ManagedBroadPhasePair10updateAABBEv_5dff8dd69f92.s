/* _ZN21ManagedBroadPhasePair10updateAABBEv
 * ManagedBroadPhasePair::updateAABB()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46559
 * Address: 0x002a31b1  Size: 0x124
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46559
 * Status: analysis listing
 */

002a31b0 <_ZN21ManagedBroadPhasePair10updateAABBEv>:
  2a31b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a31b2:	465f      	mov	r7, fp
  2a31b4:	4656      	mov	r6, sl
  2a31b6:	464d      	mov	r5, r9
  2a31b8:	4644      	mov	r4, r8
  2a31ba:	b4f0      	push	{r4, r5, r6, r7}
  2a31bc:	6843      	ldr	r3, [r0, #4]
  2a31be:	1c04      	adds	r4, r0, #0
  2a31c0:	b085      	sub	sp, #20
  2a31c2:	68da      	ldr	r2, [r3, #12]
  2a31c4:	2390      	movs	r3, #144
  2a31c6:	58d6      	ldr	r6, [r2, r3]
  2a31c8:	6802      	ldr	r2, [r0, #0]
  2a31ca:	68d2      	ldr	r2, [r2, #12]
  2a31cc:	58d3      	ldr	r3, [r2, r3]
  2a31ce:	6818      	ldr	r0, [r3, #0]
  2a31d0:	2800      	cmp	r0, #0
  2a31d2:	d038      	beq.n	2a3246 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x96>
  2a31d4:	6802      	ldr	r2, [r0, #0]
  2a31d6:	239c      	movs	r3, #156
  2a31d8:	466d      	mov	r5, sp
  2a31da:	58d3      	ldr	r3, [r2, r3]
  2a31dc:	4798      	blx	r3
  2a31de:	6883      	ldr	r3, [r0, #8]
  2a31e0:	6940      	ldr	r0, [r0, #20]
  2a31e2:	4669      	mov	r1, sp
  2a31e4:	469a      	mov	sl, r3
  2a31e6:	4683      	mov	fp, r0
  2a31e8:	6820      	ldr	r0, [r4, #0]
  2a31ea:	6803      	ldr	r3, [r0, #0]
  2a31ec:	68c2      	ldr	r2, [r0, #12]
  2a31ee:	689b      	ldr	r3, [r3, #8]
  2a31f0:	3204      	adds	r2, #4
  2a31f2:	4798      	blx	r3
  2a31f4:	4935      	ldr	r1, [pc, #212]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a31f6:	9800      	ldr	r0, [sp, #0]
  2a31f8:	f7db efc8 	blx	27f18c <_stack+0x1ff18c>
  2a31fc:	4934      	ldr	r1, [pc, #208]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a31fe:	f7db eb52 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3202:	4932      	ldr	r1, [pc, #200]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a3204:	1c07      	adds	r7, r0, #0
  2a3206:	6868      	ldr	r0, [r5, #4]
  2a3208:	f7db efc0 	blx	27f18c <_stack+0x1ff18c>
  2a320c:	4930      	ldr	r1, [pc, #192]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a320e:	f7db eb4a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3212:	492e      	ldr	r1, [pc, #184]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a3214:	4680      	mov	r8, r0
  2a3216:	68a8      	ldr	r0, [r5, #8]
  2a3218:	f7db efb8 	blx	27f18c <_stack+0x1ff18c>
  2a321c:	492c      	ldr	r1, [pc, #176]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a321e:	f7db eede 	blx	27efdc <_stack+0x1fefdc>
  2a3222:	492a      	ldr	r1, [pc, #168]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a3224:	4681      	mov	r9, r0
  2a3226:	68e8      	ldr	r0, [r5, #12]
  2a3228:	f7db efb0 	blx	27f18c <_stack+0x1ff18c>
  2a322c:	4928      	ldr	r1, [pc, #160]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a322e:	f7db eed6 	blx	27efdc <_stack+0x1fefdc>
  2a3232:	4643      	mov	r3, r8
  2a3234:	60e3      	str	r3, [r4, #12]
  2a3236:	4653      	mov	r3, sl
  2a3238:	6123      	str	r3, [r4, #16]
  2a323a:	464b      	mov	r3, r9
  2a323c:	6163      	str	r3, [r4, #20]
  2a323e:	465b      	mov	r3, fp
  2a3240:	60a7      	str	r7, [r4, #8]
  2a3242:	61a0      	str	r0, [r4, #24]
  2a3244:	61e3      	str	r3, [r4, #28]
  2a3246:	6830      	ldr	r0, [r6, #0]
  2a3248:	2800      	cmp	r0, #0
  2a324a:	d037      	beq.n	2a32bc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x10c>
  2a324c:	6802      	ldr	r2, [r0, #0]
  2a324e:	239c      	movs	r3, #156
  2a3250:	466d      	mov	r5, sp
  2a3252:	58d3      	ldr	r3, [r2, r3]
  2a3254:	4798      	blx	r3
  2a3256:	6883      	ldr	r3, [r0, #8]
  2a3258:	6940      	ldr	r0, [r0, #20]
  2a325a:	4669      	mov	r1, sp
  2a325c:	4698      	mov	r8, r3
  2a325e:	4681      	mov	r9, r0
  2a3260:	6860      	ldr	r0, [r4, #4]
  2a3262:	6803      	ldr	r3, [r0, #0]
  2a3264:	68c2      	ldr	r2, [r0, #12]
  2a3266:	689b      	ldr	r3, [r3, #8]
  2a3268:	3204      	adds	r2, #4
  2a326a:	4798      	blx	r3
  2a326c:	4917      	ldr	r1, [pc, #92]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a326e:	9800      	ldr	r0, [sp, #0]
  2a3270:	f7db ef8c 	blx	27f18c <_stack+0x1ff18c>
  2a3274:	4916      	ldr	r1, [pc, #88]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a3276:	f7db eb16 	blx	27e8a4 <_stack+0x1fe8a4>
  2a327a:	4914      	ldr	r1, [pc, #80]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a327c:	1c06      	adds	r6, r0, #0
  2a327e:	6868      	ldr	r0, [r5, #4]
  2a3280:	f7db ef84 	blx	27f18c <_stack+0x1ff18c>
  2a3284:	4912      	ldr	r1, [pc, #72]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a3286:	f7db eb0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a328a:	4910      	ldr	r1, [pc, #64]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a328c:	1c07      	adds	r7, r0, #0
  2a328e:	68a8      	ldr	r0, [r5, #8]
  2a3290:	f7db ef7c 	blx	27f18c <_stack+0x1ff18c>
  2a3294:	490e      	ldr	r1, [pc, #56]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a3296:	f7db eea2 	blx	27efdc <_stack+0x1fefdc>
  2a329a:	490c      	ldr	r1, [pc, #48]	(2a32cc <_ZN21ManagedBroadPhasePair10updateAABBEv+0x11c>)
  2a329c:	4682      	mov	sl, r0
  2a329e:	68e8      	ldr	r0, [r5, #12]
  2a32a0:	f7db ef74 	blx	27f18c <_stack+0x1ff18c>
  2a32a4:	490a      	ldr	r1, [pc, #40]	(2a32d0 <_ZN21ManagedBroadPhasePair10updateAABBEv+0x120>)
  2a32a6:	f7db ee9a 	blx	27efdc <_stack+0x1fefdc>
  2a32aa:	4643      	mov	r3, r8
  2a32ac:	62a3      	str	r3, [r4, #40]
  2a32ae:	4653      	mov	r3, sl
  2a32b0:	62e3      	str	r3, [r4, #44]
  2a32b2:	464b      	mov	r3, r9
  2a32b4:	6226      	str	r6, [r4, #32]
  2a32b6:	6267      	str	r7, [r4, #36]
  2a32b8:	6320      	str	r0, [r4, #48]
  2a32ba:	6363      	str	r3, [r4, #52]
  2a32bc:	b005      	add	sp, #20
  2a32be:	bc3c      	pop	{r2, r3, r4, r5}
  2a32c0:	4690      	mov	r8, r2
  2a32c2:	4699      	mov	r9, r3
  2a32c4:	46a2      	mov	sl, r4
  2a32c6:	46ab      	mov	fp, r5
  2a32c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a32ca:	46c0      	nop			(mov r8, r8)
  2a32cc:	42c80000 	.word	0x42c80000
  2a32d0:	41200000 	.word	0x41200000
