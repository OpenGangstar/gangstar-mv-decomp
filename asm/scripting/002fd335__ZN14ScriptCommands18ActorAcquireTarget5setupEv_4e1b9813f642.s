/* _ZN14ScriptCommands18ActorAcquireTarget5setupEv
 * ScriptCommands::ActorAcquireTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51508
 * Address: 0x002fd335  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51508
 * Status: analysis listing
 */

002fd334 <_ZN14ScriptCommands18ActorAcquireTarget5setupEv>:
  2fd334:	b570      	push	{r4, r5, r6, lr}
  2fd336:	1c03      	adds	r3, r0, #0
  2fd338:	6959      	ldr	r1, [r3, #20]
  2fd33a:	6840      	ldr	r0, [r0, #4]
  2fd33c:	f7ea fd9c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd340:	4d1a      	ldr	r5, [pc, #104]	(2fd3ac <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x78>)
  2fd342:	1c04      	adds	r4, r0, #0
  2fd344:	447d      	add	r5, pc
  2fd346:	f7a1 f927 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  2fd34a:	2800      	cmp	r0, #0
  2fd34c:	d10d      	bne.n	2fd36a <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x36>
  2fd34e:	1c20      	adds	r0, r4, #0
  2fd350:	f016 fc92 	bl	313c78 <_ZN9Character19getAttackableTargetEv>
  2fd354:	6823      	ldr	r3, [r4, #0]
  2fd356:	1c05      	adds	r5, r0, #0
  2fd358:	1c29      	adds	r1, r5, #0
  2fd35a:	6a5b      	ldr	r3, [r3, #36]
  2fd35c:	1c20      	adds	r0, r4, #0
  2fd35e:	4798      	blx	r3
  2fd360:	4b13      	ldr	r3, [pc, #76]	(2fd3b0 <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x7c>)
  2fd362:	50e5      	str	r5, [r4, r3]
  2fd364:	2d00      	cmp	r5, #0
  2fd366:	d01a      	beq.n	2fd39e <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x6a>
  2fd368:	bd70      	pop	{r4, r5, r6, pc}
  2fd36a:	f78b f957 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd36e:	6843      	ldr	r3, [r0, #4]
  2fd370:	2b00      	cmp	r3, #0
  2fd372:	ddec      	ble.n	2fd34e <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x1a>
  2fd374:	4a0f      	ldr	r2, [pc, #60]	(2fd3b4 <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x80>)
  2fd376:	6823      	ldr	r3, [r4, #0]
  2fd378:	58ad      	ldr	r5, [r5, r2]
  2fd37a:	6a5b      	ldr	r3, [r3, #36]
  2fd37c:	682a      	ldr	r2, [r5, #0]
  2fd37e:	1d11      	adds	r1, r2, #4
  2fd380:	1e50      	subs	r0, r2, #1
  2fd382:	4182      	sbcs	r2, r0
  2fd384:	4252      	negs	r2, r2
  2fd386:	4011      	ands	r1, r2
  2fd388:	1c20      	adds	r0, r4, #0
  2fd38a:	4798      	blx	r3
  2fd38c:	682a      	ldr	r2, [r5, #0]
  2fd38e:	1d13      	adds	r3, r2, #4
  2fd390:	1e51      	subs	r1, r2, #1
  2fd392:	418a      	sbcs	r2, r1
  2fd394:	4252      	negs	r2, r2
  2fd396:	4013      	ands	r3, r2
  2fd398:	4a05      	ldr	r2, [pc, #20]	(2fd3b0 <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x7c>)
  2fd39a:	50a3      	str	r3, [r4, r2]
  2fd39c:	e7e4      	b.n	2fd368 <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x34>
  2fd39e:	6823      	ldr	r3, [r4, #0]
  2fd3a0:	1c20      	adds	r0, r4, #0
  2fd3a2:	216f      	movs	r1, #111
  2fd3a4:	6b9b      	ldr	r3, [r3, #56]
  2fd3a6:	2200      	movs	r2, #0
  2fd3a8:	4798      	blx	r3
  2fd3aa:	e7dd      	b.n	2fd368 <_ZN14ScriptCommands18ActorAcquireTarget5setupEv+0x34>
  2fd3ac:	00376840 	.word	0x00376840
  2fd3b0:	0000064c 	.word	0x0000064c
  2fd3b4:	00002844 	.word	0x00002844
