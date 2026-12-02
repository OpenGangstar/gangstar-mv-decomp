/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi
 * ScriptCommands::StoryWaitCheckpointVehicle::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68143
 * Address: 0x002fd1e1  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68143
 * Status: analysis listing
 */

002fd1e0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi>:
  2fd1e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fd1e2:	4647      	mov	r7, r8
  2fd1e4:	b480      	push	{r7}
  2fd1e6:	6843      	ldr	r3, [r0, #4]
  2fd1e8:	1c04      	adds	r4, r0, #0
  2fd1ea:	6a40      	ldr	r0, [r0, #36]
  2fd1ec:	695e      	ldr	r6, [r3, #20]
  2fd1ee:	f781 e950 	blx	27e490 <_stack+0x1fe490>
  2fd1f2:	4d3a      	ldr	r5, [pc, #232]	(2fd2dc <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xfc>)
  2fd1f4:	4b3a      	ldr	r3, [pc, #232]	(2fd2e0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x100>)
  2fd1f6:	4680      	mov	r8, r0
  2fd1f8:	447d      	add	r5, pc
  2fd1fa:	58eb      	ldr	r3, [r5, r3]
  2fd1fc:	6818      	ldr	r0, [r3, #0]
  2fd1fe:	6803      	ldr	r3, [r0, #0]
  2fd200:	6c5b      	ldr	r3, [r3, #68]
  2fd202:	4798      	blx	r3
  2fd204:	1e05      	subs	r5, r0, #0
  2fd206:	d048      	beq.n	2fd29a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xba>
  2fd208:	4643      	mov	r3, r8
  2fd20a:	2701      	movs	r7, #1
  2fd20c:	2b01      	cmp	r3, #1
  2fd20e:	d907      	bls.n	2fd220 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x40>
  2fd210:	69e8      	ldr	r0, [r5, #28]
  2fd212:	2800      	cmp	r0, #0
  2fd214:	d041      	beq.n	2fd29a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xba>
  2fd216:	6a61      	ldr	r1, [r4, #36]
  2fd218:	f781 eb20 	blx	27e85c <_stack+0x1fe85c>
  2fd21c:	4247      	negs	r7, r0
  2fd21e:	4147      	adcs	r7, r0
  2fd220:	1c30      	adds	r0, r6, #0
  2fd222:	2100      	movs	r1, #0
  2fd224:	f7ff fe98 	bl	2fcf58 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb>
  2fd228:	2800      	cmp	r0, #0
  2fd22a:	d013      	beq.n	2fd254 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x74>
  2fd22c:	2f00      	cmp	r7, #0
  2fd22e:	d136      	bne.n	2fd29e <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xbe>
  2fd230:	f00b fdaa 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd234:	6aa3      	ldr	r3, [r4, #40]
  2fd236:	6842      	ldr	r2, [r0, #4]
  2fd238:	429a      	cmp	r2, r3
  2fd23a:	d02c      	beq.n	2fd296 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xb6>
  2fd23c:	f7d0 fd8c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd240:	6aa1      	ldr	r1, [r4, #40]
  2fd242:	2200      	movs	r2, #0
  2fd244:	f7d0 fea4 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  2fd248:	f00b fd9e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd24c:	6aa3      	ldr	r3, [r4, #40]
  2fd24e:	6043      	str	r3, [r0, #4]
  2fd250:	2000      	movs	r0, #0
  2fd252:	e012      	b.n	2fd27a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x9a>
  2fd254:	2d00      	cmp	r5, #0
  2fd256:	d013      	beq.n	2fd280 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xa0>
  2fd258:	f00b fd96 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd25c:	6843      	ldr	r3, [r0, #4]
  2fd25e:	3301      	adds	r3, #1
  2fd260:	d019      	beq.n	2fd296 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xb6>
  2fd262:	f00b fd91 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd266:	2301      	movs	r3, #1
  2fd268:	425b      	negs	r3, r3
  2fd26a:	6043      	str	r3, [r0, #4]
  2fd26c:	f7d0 fd74 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd270:	69a1      	ldr	r1, [r4, #24]
  2fd272:	2200      	movs	r2, #0
  2fd274:	f7d0 fe8c 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  2fd278:	2000      	movs	r0, #0
  2fd27a:	bc04      	pop	{r2}
  2fd27c:	4690      	mov	r8, r2
  2fd27e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fd280:	f00b fd82 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd284:	6843      	ldr	r3, [r0, #4]
  2fd286:	3301      	adds	r3, #1
  2fd288:	d016      	beq.n	2fd2b8 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xd8>
  2fd28a:	f00b fd7d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd28e:	6aa3      	ldr	r3, [r4, #40]
  2fd290:	6842      	ldr	r2, [r0, #4]
  2fd292:	429a      	cmp	r2, r3
  2fd294:	d009      	beq.n	2fd2aa <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0xca>
  2fd296:	2000      	movs	r0, #0
  2fd298:	e7ef      	b.n	2fd27a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x9a>
  2fd29a:	2700      	movs	r7, #0
  2fd29c:	e7c0      	b.n	2fd220 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x40>
  2fd29e:	1c30      	adds	r0, r6, #0
  2fd2a0:	2101      	movs	r1, #1
  2fd2a2:	f7ff fe59 	bl	2fcf58 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb>
  2fd2a6:	2001      	movs	r0, #1
  2fd2a8:	e7e7      	b.n	2fd27a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x9a>
  2fd2aa:	f00b fd6d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd2ae:	2301      	movs	r3, #1
  2fd2b0:	425b      	negs	r3, r3
  2fd2b2:	6043      	str	r3, [r0, #4]
  2fd2b4:	2000      	movs	r0, #0
  2fd2b6:	e7e0      	b.n	2fd27a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x9a>
  2fd2b8:	f00b fd66 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd2bc:	1c05      	adds	r5, r0, #0
  2fd2be:	f7d0 fd4b 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd2c2:	6840      	ldr	r0, [r0, #4]
  2fd2c4:	f7e7 fcee 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  2fd2c8:	6068      	str	r0, [r5, #4]
  2fd2ca:	f7d0 fd45 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fd2ce:	69e1      	ldr	r1, [r4, #28]
  2fd2d0:	2200      	movs	r2, #0
  2fd2d2:	f7d0 fe5d 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  2fd2d6:	2000      	movs	r0, #0
  2fd2d8:	e7cf      	b.n	2fd27a <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6updateEi+0x9a>
  2fd2da:	46c0      	nop			(mov r8, r8)
  2fd2dc:	0037698c 	.word	0x0037698c
  2fd2e0:	00002844 	.word	0x00002844
