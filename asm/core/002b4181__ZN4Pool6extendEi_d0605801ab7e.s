/* _ZN4Pool6extendEi
 * Pool::extend(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55316
 * Address: 0x002b4181  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Pool; source-marker subsystem differs:world
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55316
 * Status: analysis listing
 */

002b4180 <_ZN4Pool6extendEi>:
  2b4180:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b4182:	4657      	mov	r7, sl
  2b4184:	4646      	mov	r6, r8
  2b4186:	b4c0      	push	{r6, r7}
  2b4188:	6943      	ldr	r3, [r0, #20]
  2b418a:	4d30      	ldr	r5, [pc, #192]	(2b424c <_ZN4Pool6extendEi+0xcc>)
  2b418c:	b083      	sub	sp, #12
  2b418e:	1acb      	subs	r3, r1, r3
  2b4190:	447d      	add	r5, pc
  2b4192:	1c04      	adds	r4, r0, #0
  2b4194:	1c0e      	adds	r6, r1, #0
  2b4196:	2b00      	cmp	r3, #0
  2b4198:	dd07      	ble.n	2b41aa <_ZN4Pool6extendEi+0x2a>
  2b419a:	69c2      	ldr	r2, [r0, #28]
  2b419c:	6983      	ldr	r3, [r0, #24]
  2b419e:	1ad3      	subs	r3, r2, r3
  2b41a0:	109b      	asrs	r3, r3, #2
  2b41a2:	469a      	mov	sl, r3
  2b41a4:	4551      	cmp	r1, sl
  2b41a6:	dc05      	bgt.n	2b41b4 <_ZN4Pool6extendEi+0x34>
  2b41a8:	6161      	str	r1, [r4, #20]
  2b41aa:	b003      	add	sp, #12
  2b41ac:	bc0c      	pop	{r2, r3}
  2b41ae:	4690      	mov	r8, r2
  2b41b0:	469a      	mov	sl, r3
  2b41b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b41b4:	2300      	movs	r3, #0
  2b41b6:	aa01      	add	r2, sp, #4
  2b41b8:	3018      	adds	r0, #24
  2b41ba:	9301      	str	r3, [sp, #4]
  2b41bc:	f7ff ffcc 	bl	2b4158 <_ZNSt6vectorIP4Node13GameAllocatorIS1_EE6resizeEjRKS1_>
  2b41c0:	f7ce f922 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b41c4:	4b22      	ldr	r3, [pc, #136]	(2b4250 <_ZN4Pool6extendEi+0xd0>)
  2b41c6:	58c3      	ldr	r3, [r0, r3]
  2b41c8:	6a18      	ldr	r0, [r3, #32]
  2b41ca:	6803      	ldr	r3, [r0, #0]
  2b41cc:	68db      	ldr	r3, [r3, #12]
  2b41ce:	4798      	blx	r3
  2b41d0:	6962      	ldr	r2, [r4, #20]
  2b41d2:	60e0      	str	r0, [r4, #12]
  2b41d4:	4296      	cmp	r6, r2
  2b41d6:	dd1c      	ble.n	2b4212 <_ZN4Pool6extendEi+0x92>
  2b41d8:	4b1e      	ldr	r3, [pc, #120]	(2b4254 <_ZN4Pool6extendEi+0xd4>)
  2b41da:	18ed      	adds	r5, r5, r3
  2b41dc:	46a8      	mov	r8, r5
  2b41de:	f7ce f91d 	bl	28241c <_Z14GetVideoDriverv>
  2b41e2:	6821      	ldr	r1, [r4, #0]
  2b41e4:	6862      	ldr	r2, [r4, #4]
  2b41e6:	f1c1 fbed 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2b41ea:	22ab      	movs	r2, #171
  2b41ec:	2301      	movs	r3, #1
  2b41ee:	1c07      	adds	r7, r0, #0
  2b41f0:	4641      	mov	r1, r8
  2b41f2:	2014      	movs	r0, #20
  2b41f4:	f7cd f994 	bl	281520 <_Z11CustomAllocjPKcii>
  2b41f8:	1c39      	adds	r1, r7, #0
  2b41fa:	1c05      	adds	r5, r0, #0
  2b41fc:	f7ff f99a 	bl	2b3534 <_ZN4NodeC1EPN6glitch5scene10ISceneNodeE>
  2b4200:	6963      	ldr	r3, [r4, #20]
  2b4202:	1c5a      	adds	r2, r3, #1
  2b4204:	6162      	str	r2, [r4, #20]
  2b4206:	69a2      	ldr	r2, [r4, #24]
  2b4208:	009b      	lsls	r3, r3, #2
  2b420a:	509d      	str	r5, [r3, r2]
  2b420c:	6962      	ldr	r2, [r4, #20]
  2b420e:	4296      	cmp	r6, r2
  2b4210:	dce5      	bgt.n	2b41de <_ZN4Pool6extendEi+0x5e>
  2b4212:	6923      	ldr	r3, [r4, #16]
  2b4214:	2b00      	cmp	r3, #0
  2b4216:	ddc8      	ble.n	2b41aa <_ZN4Pool6extendEi+0x2a>
  2b4218:	4651      	mov	r1, sl
  2b421a:	3901      	subs	r1, #1
  2b421c:	0089      	lsls	r1, r1, #2
  2b421e:	2300      	movs	r3, #0
  2b4220:	e000      	b.n	2b4224 <_ZN4Pool6extendEi+0xa4>
  2b4222:	6962      	ldr	r2, [r4, #20]
  2b4224:	69a5      	ldr	r5, [r4, #24]
  2b4226:	3a01      	subs	r2, #1
  2b4228:	1ad2      	subs	r2, r2, r3
  2b422a:	0092      	lsls	r2, r2, #2
  2b422c:	5952      	ldr	r2, [r2, r5]
  2b422e:	1868      	adds	r0, r5, r1
  2b4230:	6806      	ldr	r6, [r0, #0]
  2b4232:	6002      	str	r2, [r0, #0]
  2b4234:	6960      	ldr	r0, [r4, #20]
  2b4236:	69a2      	ldr	r2, [r4, #24]
  2b4238:	3904      	subs	r1, #4
  2b423a:	3801      	subs	r0, #1
  2b423c:	1ac0      	subs	r0, r0, r3
  2b423e:	0080      	lsls	r0, r0, #2
  2b4240:	5086      	str	r6, [r0, r2]
  2b4242:	6922      	ldr	r2, [r4, #16]
  2b4244:	3301      	adds	r3, #1
  2b4246:	429a      	cmp	r2, r3
  2b4248:	dceb      	bgt.n	2b4222 <_ZN4Pool6extendEi+0xa2>
  2b424a:	e7ae      	b.n	2b41aa <_ZN4Pool6extendEi+0x2a>
  2b424c:	003bf9f4 	.word	0x003bf9f4
  2b4250:	000179bc 	.word	0x000179bc
  2b4254:	fff45a00 	.word	0xfff45a00
