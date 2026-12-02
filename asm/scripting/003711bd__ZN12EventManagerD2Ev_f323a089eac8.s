/* _ZN12EventManagerD2Ev
 * EventManager::~EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50506
 * Address: 0x003711bd  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50506
 * Status: analysis listing
 */

003711bc <_ZN12EventManagerD2Ev>:
  3711bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3711be:	4647      	mov	r7, r8
  3711c0:	b480      	push	{r7}
  3711c2:	4a25      	ldr	r2, [pc, #148]	(371258 <_ZN12EventManagerD2Ev+0x9c>)
  3711c4:	4b25      	ldr	r3, [pc, #148]	(37125c <_ZN12EventManagerD2Ev+0xa0>)
  3711c6:	1c05      	adds	r5, r0, #0
  3711c8:	4690      	mov	r8, r2
  3711ca:	44f8      	add	r8, pc
  3711cc:	4642      	mov	r2, r8
  3711ce:	58d3      	ldr	r3, [r2, r3]
  3711d0:	1c06      	adds	r6, r0, #0
  3711d2:	351c      	adds	r5, #28
  3711d4:	3308      	adds	r3, #8
  3711d6:	6003      	str	r3, [r0, #0]
  3711d8:	69c0      	ldr	r0, [r0, #28]
  3711da:	4285      	cmp	r5, r0
  3711dc:	d101      	bne.n	3711e2 <_ZN12EventManagerD2Ev+0x26>
  3711de:	e006      	b.n	3711ee <_ZN12EventManagerD2Ev+0x32>
  3711e0:	1c20      	adds	r0, r4, #0
  3711e2:	6804      	ldr	r4, [r0, #0]
  3711e4:	2100      	movs	r1, #0
  3711e6:	f710 f8e7 	bl	2813b8 <_Z10CustomFreePvi>
  3711ea:	42a5      	cmp	r5, r4
  3711ec:	d1f8      	bne.n	3711e0 <_ZN12EventManagerD2Ev+0x24>
  3711ee:	6a70      	ldr	r0, [r6, #36]
  3711f0:	1c37      	adds	r7, r6, #0
  3711f2:	3724      	adds	r7, #36
  3711f4:	61f5      	str	r5, [r6, #28]
  3711f6:	6235      	str	r5, [r6, #32]
  3711f8:	4287      	cmp	r7, r0
  3711fa:	d101      	bne.n	371200 <_ZN12EventManagerD2Ev+0x44>
  3711fc:	e006      	b.n	37120c <_ZN12EventManagerD2Ev+0x50>
  3711fe:	1c20      	adds	r0, r4, #0
  371200:	6804      	ldr	r4, [r0, #0]
  371202:	2100      	movs	r1, #0
  371204:	f710 f8d8 	bl	2813b8 <_Z10CustomFreePvi>
  371208:	42a7      	cmp	r7, r4
  37120a:	d1f8      	bne.n	3711fe <_ZN12EventManagerD2Ev+0x42>
  37120c:	69f0      	ldr	r0, [r6, #28]
  37120e:	6277      	str	r7, [r6, #36]
  371210:	62b7      	str	r7, [r6, #40]
  371212:	4285      	cmp	r5, r0
  371214:	d101      	bne.n	37121a <_ZN12EventManagerD2Ev+0x5e>
  371216:	e006      	b.n	371226 <_ZN12EventManagerD2Ev+0x6a>
  371218:	1c20      	adds	r0, r4, #0
  37121a:	6804      	ldr	r4, [r0, #0]
  37121c:	2100      	movs	r1, #0
  37121e:	f710 f8cb 	bl	2813b8 <_Z10CustomFreePvi>
  371222:	42a5      	cmp	r5, r4
  371224:	d1f8      	bne.n	371218 <_ZN12EventManagerD2Ev+0x5c>
  371226:	6973      	ldr	r3, [r6, #20]
  371228:	61f5      	str	r5, [r6, #28]
  37122a:	6235      	str	r5, [r6, #32]
  37122c:	2b00      	cmp	r3, #0
  37122e:	d009      	beq.n	371244 <_ZN12EventManagerD2Ev+0x88>
  371230:	1d34      	adds	r4, r6, #4
  371232:	68b1      	ldr	r1, [r6, #8]
  371234:	1c20      	adds	r0, r4, #0
  371236:	f7ff ff3f 	bl	3710b8 <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS7_EEENS_10_Select1stISB_EENS_11_MapTraitsTISB_EESaISB_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  37123a:	2300      	movs	r3, #0
  37123c:	60f4      	str	r4, [r6, #12]
  37123e:	60b3      	str	r3, [r6, #8]
  371240:	6134      	str	r4, [r6, #16]
  371242:	6173      	str	r3, [r6, #20]
  371244:	4b06      	ldr	r3, [pc, #24]	(371260 <_ZN12EventManagerD2Ev+0xa4>)
  371246:	4642      	mov	r2, r8
  371248:	1c30      	adds	r0, r6, #0
  37124a:	58d3      	ldr	r3, [r2, r3]
  37124c:	3308      	adds	r3, #8
  37124e:	6033      	str	r3, [r6, #0]
  371250:	bc04      	pop	{r2}
  371252:	4690      	mov	r8, r2
  371254:	bdf0      	pop	{r4, r5, r6, r7, pc}
  371256:	46c0      	nop			(mov r8, r8)
  371258:	003029ba 	.word	0x003029ba
  37125c:	00003508 	.word	0x00003508
  371260:	00001d04 	.word	0x00001d04
