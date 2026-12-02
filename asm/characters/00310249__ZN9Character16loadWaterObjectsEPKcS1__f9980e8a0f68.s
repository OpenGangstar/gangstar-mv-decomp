/* _ZN9Character16loadWaterObjectsEPKcS1_
 * Character::loadWaterObjects(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46038
 * Address: 0x00310249  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46038
 * Status: analysis listing
 */

00310248 <_ZN9Character16loadWaterObjectsEPKcS1_>:
  310248:	b570      	push	{r4, r5, r6, lr}
  31024a:	1c06      	adds	r6, r0, #0
  31024c:	1c0d      	adds	r5, r1, #0
  31024e:	f7a3 fb6b 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  310252:	1c31      	adds	r1, r6, #0
  310254:	2208      	movs	r2, #8
  310256:	2300      	movs	r3, #0
  310258:	f7a3 fffe 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  31025c:	4c07      	ldr	r4, [pc, #28]	(31027c <_ZN9Character16loadWaterObjectsEPKcS1_+0x34>)
  31025e:	4b08      	ldr	r3, [pc, #32]	(310280 <_ZN9Character16loadWaterObjectsEPKcS1_+0x38>)
  310260:	447c      	add	r4, pc
  310262:	58e3      	ldr	r3, [r4, r3]
  310264:	6018      	str	r0, [r3, #0]
  310266:	f7a3 fb5f 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  31026a:	1c29      	adds	r1, r5, #0
  31026c:	2208      	movs	r2, #8
  31026e:	2300      	movs	r3, #0
  310270:	f7a3 fff2 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  310274:	4b03      	ldr	r3, [pc, #12]	(310284 <_ZN9Character16loadWaterObjectsEPKcS1_+0x3c>)
  310276:	58e3      	ldr	r3, [r4, r3]
  310278:	6018      	str	r0, [r3, #0]
  31027a:	bd70      	pop	{r4, r5, r6, pc}
  31027c:	00363924 	.word	0x00363924
  310280:	00000aa0 	.word	0x00000aa0
  310284:	00000ed4 	.word	0x00000ed4
