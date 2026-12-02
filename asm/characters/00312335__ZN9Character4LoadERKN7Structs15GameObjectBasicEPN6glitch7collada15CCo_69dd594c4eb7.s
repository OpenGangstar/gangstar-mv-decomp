/* _ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE
 * Character::Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55566
 * Address: 0x00312335  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55566
 * Status: analysis listing
 */

00312334 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>:
  312334:	b570      	push	{r4, r5, r6, lr}
  312336:	1c04      	adds	r4, r0, #0
  312338:	b084      	sub	sp, #16
  31233a:	f78f fdc5 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  31233e:	6920      	ldr	r0, [r4, #16]
  312340:	2800      	cmp	r0, #0
  312342:	d023      	beq.n	31238c <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x58>
  312344:	ad01      	add	r5, sp, #4
  312346:	2300      	movs	r3, #0
  312348:	4911      	ldr	r1, [pc, #68]	(312390 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x5c>)
  31234a:	1c2a      	adds	r2, r5, #0
  31234c:	9301      	str	r3, [sp, #4]
  31234e:	606b      	str	r3, [r5, #4]
  312350:	60ab      	str	r3, [r5, #8]
  312352:	f0d8 fb1d 	bl	3ea990 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIPS1_NS_4core10SAllocatorIS4_LNS_6memory13E_MEMORY_HINTE0EEEE>
  312356:	9801      	ldr	r0, [sp, #4]
  312358:	686b      	ldr	r3, [r5, #4]
  31235a:	1a1b      	subs	r3, r3, r0
  31235c:	109b      	asrs	r3, r3, #2
  31235e:	2b00      	cmp	r3, #0
  312360:	d010      	beq.n	312384 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x50>
  312362:	2300      	movs	r3, #0
  312364:	2400      	movs	r4, #0
  312366:	26d4      	movs	r6, #212
  312368:	009b      	lsls	r3, r3, #2
  31236a:	5818      	ldr	r0, [r3, r0]
  31236c:	2196      	movs	r1, #150
  31236e:	3401      	adds	r4, #1
  312370:	6803      	ldr	r3, [r0, #0]
  312372:	599b      	ldr	r3, [r3, r6]
  312374:	4798      	blx	r3
  312376:	6828      	ldr	r0, [r5, #0]
  312378:	686a      	ldr	r2, [r5, #4]
  31237a:	1c23      	adds	r3, r4, #0
  31237c:	1a12      	subs	r2, r2, r0
  31237e:	1092      	asrs	r2, r2, #2
  312380:	42a2      	cmp	r2, r4
  312382:	d8f1      	bhi.n	312368 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x34>
  312384:	2800      	cmp	r0, #0
  312386:	d001      	beq.n	31238c <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x58>
  312388:	f76f f864 	bl	281454 <_Z10GlitchFreePv>
  31238c:	b004      	add	sp, #16
  31238e:	bd70      	pop	{r4, r5, r6, pc}
  312390:	73656164 	.word	0x73656164
