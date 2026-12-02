/* _ZN12EventManagerD1Ev
 * EventManager::~EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65600
 * Address: 0x00371101  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65600
 * Status: analysis listing
 */

00371100 <_ZN12EventManagerD1Ev>:
  371100:	b5f0      	push	{r4, r5, r6, r7, lr}
  371102:	4647      	mov	r7, r8
  371104:	b480      	push	{r7}
  371106:	4a25      	ldr	r2, [pc, #148]	(37119c <_ZN12EventManagerD1Ev+0x9c>)
  371108:	4b25      	ldr	r3, [pc, #148]	(3711a0 <_ZN12EventManagerD1Ev+0xa0>)
  37110a:	1c05      	adds	r5, r0, #0
  37110c:	4690      	mov	r8, r2
  37110e:	44f8      	add	r8, pc
  371110:	4642      	mov	r2, r8
  371112:	58d3      	ldr	r3, [r2, r3]
  371114:	1c06      	adds	r6, r0, #0
  371116:	351c      	adds	r5, #28
  371118:	3308      	adds	r3, #8
  37111a:	6003      	str	r3, [r0, #0]
  37111c:	69c0      	ldr	r0, [r0, #28]
  37111e:	4285      	cmp	r5, r0
  371120:	d101      	bne.n	371126 <_ZN12EventManagerD1Ev+0x26>
  371122:	e006      	b.n	371132 <_ZN12EventManagerD1Ev+0x32>
  371124:	1c20      	adds	r0, r4, #0
  371126:	6804      	ldr	r4, [r0, #0]
  371128:	2100      	movs	r1, #0
  37112a:	f710 f945 	bl	2813b8 <_Z10CustomFreePvi>
  37112e:	42a5      	cmp	r5, r4
  371130:	d1f8      	bne.n	371124 <_ZN12EventManagerD1Ev+0x24>
  371132:	6a70      	ldr	r0, [r6, #36]
  371134:	1c37      	adds	r7, r6, #0
  371136:	3724      	adds	r7, #36
  371138:	61f5      	str	r5, [r6, #28]
  37113a:	6235      	str	r5, [r6, #32]
  37113c:	4287      	cmp	r7, r0
  37113e:	d101      	bne.n	371144 <_ZN12EventManagerD1Ev+0x44>
  371140:	e006      	b.n	371150 <_ZN12EventManagerD1Ev+0x50>
  371142:	1c20      	adds	r0, r4, #0
  371144:	6804      	ldr	r4, [r0, #0]
  371146:	2100      	movs	r1, #0
  371148:	f710 f936 	bl	2813b8 <_Z10CustomFreePvi>
  37114c:	42a7      	cmp	r7, r4
  37114e:	d1f8      	bne.n	371142 <_ZN12EventManagerD1Ev+0x42>
  371150:	69f0      	ldr	r0, [r6, #28]
  371152:	6277      	str	r7, [r6, #36]
  371154:	62b7      	str	r7, [r6, #40]
  371156:	4285      	cmp	r5, r0
  371158:	d101      	bne.n	37115e <_ZN12EventManagerD1Ev+0x5e>
  37115a:	e006      	b.n	37116a <_ZN12EventManagerD1Ev+0x6a>
  37115c:	1c20      	adds	r0, r4, #0
  37115e:	6804      	ldr	r4, [r0, #0]
  371160:	2100      	movs	r1, #0
  371162:	f710 f929 	bl	2813b8 <_Z10CustomFreePvi>
  371166:	42a5      	cmp	r5, r4
  371168:	d1f8      	bne.n	37115c <_ZN12EventManagerD1Ev+0x5c>
  37116a:	6973      	ldr	r3, [r6, #20]
  37116c:	61f5      	str	r5, [r6, #28]
  37116e:	6235      	str	r5, [r6, #32]
  371170:	2b00      	cmp	r3, #0
  371172:	d009      	beq.n	371188 <_ZN12EventManagerD1Ev+0x88>
  371174:	1d34      	adds	r4, r6, #4
  371176:	68b1      	ldr	r1, [r6, #8]
  371178:	1c20      	adds	r0, r4, #0
  37117a:	f7ff ff9d 	bl	3710b8 <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS7_EEENS_10_Select1stISB_EENS_11_MapTraitsTISB_EESaISB_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  37117e:	2300      	movs	r3, #0
  371180:	60f4      	str	r4, [r6, #12]
  371182:	60b3      	str	r3, [r6, #8]
  371184:	6134      	str	r4, [r6, #16]
  371186:	6173      	str	r3, [r6, #20]
  371188:	4b06      	ldr	r3, [pc, #24]	(3711a4 <_ZN12EventManagerD1Ev+0xa4>)
  37118a:	4642      	mov	r2, r8
  37118c:	1c30      	adds	r0, r6, #0
  37118e:	58d3      	ldr	r3, [r2, r3]
  371190:	3308      	adds	r3, #8
  371192:	6033      	str	r3, [r6, #0]
  371194:	bc04      	pop	{r2}
  371196:	4690      	mov	r8, r2
  371198:	bdf0      	pop	{r4, r5, r6, r7, pc}
  37119a:	46c0      	nop			(mov r8, r8)
  37119c:	00302a76 	.word	0x00302a76
  3711a0:	00003508 	.word	0x00003508
  3711a4:	00001d04 	.word	0x00001d04
