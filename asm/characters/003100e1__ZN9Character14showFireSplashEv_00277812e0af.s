/* _ZN9Character14showFireSplashEv
 * Character::showFireSplash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58945
 * Address: 0x003100e1  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58945
 * Status: analysis listing
 */

003100e0 <_ZN9Character14showFireSplashEv>:
  3100e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3100e2:	4647      	mov	r7, r8
  3100e4:	b480      	push	{r7}
  3100e6:	4c36      	ldr	r4, [pc, #216]	(3101c0 <_ZN9Character14showFireSplashEv+0xe0>)
  3100e8:	4b36      	ldr	r3, [pc, #216]	(3101c4 <_ZN9Character14showFireSplashEv+0xe4>)
  3100ea:	b086      	sub	sp, #24
  3100ec:	447c      	add	r4, pc
  3100ee:	58e3      	ldr	r3, [r4, r3]
  3100f0:	1c05      	adds	r5, r0, #0
  3100f2:	781b      	ldrb	r3, [r3, #0]
  3100f4:	2b00      	cmp	r3, #0
  3100f6:	d103      	bne.n	310100 <_ZN9Character14showFireSplashEv+0x20>
  3100f8:	b006      	add	sp, #24
  3100fa:	bc04      	pop	{r2}
  3100fc:	4690      	mov	r8, r2
  3100fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310100:	4f31      	ldr	r7, [pc, #196]	(3101c8 <_ZN9Character14showFireSplashEv+0xe8>)
  310102:	f7a3 fc11 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  310106:	2300      	movs	r3, #0
  310108:	59e9      	ldr	r1, [r5, r7]
  31010a:	2200      	movs	r2, #0
  31010c:	9300      	str	r3, [sp, #0]
  31010e:	f7a3 ff27 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  310112:	4b2e      	ldr	r3, [pc, #184]	(3101cc <_ZN9Character14showFireSplashEv+0xec>)
  310114:	1c06      	adds	r6, r0, #0
  310116:	4698      	mov	r8, r3
  310118:	50e8      	str	r0, [r5, r3]
  31011a:	2800      	cmp	r0, #0
  31011c:	d040      	beq.n	3101a0 <_ZN9Character14showFireSplashEv+0xc0>
  31011e:	f772 f973 	bl	282408 <_ZN11Application11GetInstanceEv>
  310122:	4b2b      	ldr	r3, [pc, #172]	(3101d0 <_ZN9Character14showFireSplashEv+0xf0>)
  310124:	4c29      	ldr	r4, [pc, #164]	(3101cc <_ZN9Character14showFireSplashEv+0xec>)
  310126:	58c3      	ldr	r3, [r0, r3]
  310128:	5929      	ldr	r1, [r5, r4]
  31012a:	69db      	ldr	r3, [r3, #28]
  31012c:	6858      	ldr	r0, [r3, #4]
  31012e:	6803      	ldr	r3, [r0, #0]
  310130:	6ddb      	ldr	r3, [r3, #92]
  310132:	4798      	blx	r3
  310134:	5928      	ldr	r0, [r5, r4]
  310136:	2800      	cmp	r0, #0
  310138:	d0de      	beq.n	3100f8 <_ZN9Character14showFireSplashEv+0x18>
  31013a:	6803      	ldr	r3, [r0, #0]
  31013c:	2101      	movs	r1, #1
  31013e:	af03      	add	r7, sp, #12
  310140:	6c9b      	ldr	r3, [r3, #72]
  310142:	4798      	blx	r3
  310144:	592e      	ldr	r6, [r5, r4]
  310146:	23a4      	movs	r3, #164
  310148:	1c38      	adds	r0, r7, #0
  31014a:	6832      	ldr	r2, [r6, #0]
  31014c:	1c29      	adds	r1, r5, #0
  31014e:	58d3      	ldr	r3, [r2, r3]
  310150:	4698      	mov	r8, r3
  310152:	682b      	ldr	r3, [r5, #0]
  310154:	6ddb      	ldr	r3, [r3, #92]
  310156:	4798      	blx	r3
  310158:	1c30      	adds	r0, r6, #0
  31015a:	1c39      	adds	r1, r7, #0
  31015c:	47c0      	blx	r8
  31015e:	5928      	ldr	r0, [r5, r4]
  310160:	23b8      	movs	r3, #184
  310162:	2101      	movs	r1, #1
  310164:	6802      	ldr	r2, [r0, #0]
  310166:	58d3      	ldr	r3, [r2, r3]
  310168:	4798      	blx	r3
  31016a:	5928      	ldr	r0, [r5, r4]
  31016c:	f0d9 f9c2 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  310170:	6803      	ldr	r3, [r0, #0]
  310172:	6898      	ldr	r0, [r3, #8]
  310174:	6803      	ldr	r3, [r0, #0]
  310176:	6c5b      	ldr	r3, [r3, #68]
  310178:	4798      	blx	r3
  31017a:	1e04      	subs	r4, r0, #0
  31017c:	d0bc      	beq.n	3100f8 <_ZN9Character14showFireSplashEv+0x18>
  31017e:	6823      	ldr	r3, [r4, #0]
  310180:	1c20      	adds	r0, r4, #0
  310182:	2101      	movs	r1, #1
  310184:	6c1b      	ldr	r3, [r3, #64]
  310186:	4798      	blx	r3
  310188:	6823      	ldr	r3, [r4, #0]
  31018a:	6921      	ldr	r1, [r4, #16]
  31018c:	1c20      	adds	r0, r4, #0
  31018e:	68db      	ldr	r3, [r3, #12]
  310190:	4798      	blx	r3
  310192:	6823      	ldr	r3, [r4, #0]
  310194:	21fe      	movs	r1, #254
  310196:	1c20      	adds	r0, r4, #0
  310198:	6c9b      	ldr	r3, [r3, #72]
  31019a:	0589      	lsls	r1, r1, #22
  31019c:	4798      	blx	r3
  31019e:	e7ab      	b.n	3100f8 <_ZN9Character14showFireSplashEv+0x18>
  3101a0:	490c      	ldr	r1, [pc, #48]	(3101d4 <_ZN9Character14showFireSplashEv+0xf4>)
  3101a2:	1c28      	adds	r0, r5, #0
  3101a4:	1861      	adds	r1, r4, r1
  3101a6:	f7ff ff81 	bl	3100ac <_ZN9Character15loadFireObjectsEPKc>
  3101aa:	f7a3 fbbd 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3101ae:	2300      	movs	r3, #0
  3101b0:	59e9      	ldr	r1, [r5, r7]
  3101b2:	2200      	movs	r2, #0
  3101b4:	9600      	str	r6, [sp, #0]
  3101b6:	f7a3 fed3 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  3101ba:	4643      	mov	r3, r8
  3101bc:	50e8      	str	r0, [r5, r3]
  3101be:	e7ae      	b.n	31011e <_ZN9Character14showFireSplashEv+0x3e>
  3101c0:	00363a98 	.word	0x00363a98
  3101c4:	00001da4 	.word	0x00001da4
  3101c8:	0000066c 	.word	0x0000066c
  3101cc:	000004c4 	.word	0x000004c4
  3101d0:	000179bc 	.word	0x000179bc
  3101d4:	fff49864 	.word	0xfff49864
