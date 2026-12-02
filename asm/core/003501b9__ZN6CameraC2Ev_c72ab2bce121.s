/* _ZN6CameraC2Ev
 * Camera::Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67653
 * Address: 0x003501b9  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67653
 * Status: analysis listing
 */

003501b8 <_ZN6CameraC2Ev>:
  3501b8:	b570      	push	{r4, r5, r6, lr}
  3501ba:	4b14      	ldr	r3, [pc, #80]	(35020c <_ZN6CameraC2Ev+0x54>)
  3501bc:	4a14      	ldr	r2, [pc, #80]	(350210 <_ZN6CameraC2Ev+0x58>)
  3501be:	2121      	movs	r1, #33
  3501c0:	447b      	add	r3, pc
  3501c2:	589a      	ldr	r2, [r3, r2]
  3501c4:	1c04      	adds	r4, r0, #0
  3501c6:	3208      	adds	r2, #8
  3501c8:	6002      	str	r2, [r0, #0]
  3501ca:	2200      	movs	r2, #0
  3501cc:	6082      	str	r2, [r0, #8]
  3501ce:	60c2      	str	r2, [r0, #12]
  3501d0:	6102      	str	r2, [r0, #16]
  3501d2:	6142      	str	r2, [r0, #20]
  3501d4:	6182      	str	r2, [r0, #24]
  3501d6:	61c2      	str	r2, [r0, #28]
  3501d8:	2200      	movs	r2, #0
  3501da:	5442      	strb	r2, [r0, r1]
  3501dc:	6242      	str	r2, [r0, #36]
  3501de:	6282      	str	r2, [r0, #40]
  3501e0:	4a0c      	ldr	r2, [pc, #48]	(350214 <_ZN6CameraC2Ev+0x5c>)
  3501e2:	589d      	ldr	r5, [r3, r2]
  3501e4:	682a      	ldr	r2, [r5, #0]
  3501e6:	2a00      	cmp	r2, #0
  3501e8:	d001      	beq.n	3501ee <_ZN6CameraC2Ev+0x36>
  3501ea:	1c20      	adds	r0, r4, #0
  3501ec:	bd70      	pop	{r4, r5, r6, pc}
  3501ee:	490a      	ldr	r1, [pc, #40]	(350218 <_ZN6CameraC2Ev+0x60>)
  3501f0:	2216      	movs	r2, #22
  3501f2:	2058      	movs	r0, #88
  3501f4:	1859      	adds	r1, r3, r1
  3501f6:	2301      	movs	r3, #1
  3501f8:	f731 f992 	bl	281520 <_Z11CustomAllocjPKcii>
  3501fc:	2101      	movs	r1, #1
  3501fe:	1c06      	adds	r6, r0, #0
  350200:	2200      	movs	r2, #0
  350202:	2300      	movs	r3, #0
  350204:	f758 f9f4 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  350208:	602e      	str	r6, [r5, #0]
  35020a:	e7ee      	b.n	3501ea <_ZN6CameraC2Ev+0x32>
  35020c:	003239c4 	.word	0x003239c4
  350210:	00003608 	.word	0x00003608
  350214:	00000a24 	.word	0x00000a24
  350218:	fff4ef6c 	.word	0xfff4ef6c
