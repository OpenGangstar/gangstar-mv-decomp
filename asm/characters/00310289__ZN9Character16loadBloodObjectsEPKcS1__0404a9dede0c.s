/* _ZN9Character16loadBloodObjectsEPKcS1_
 * Character::loadBloodObjects(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46496
 * Address: 0x00310289  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46496
 * Status: analysis listing
 */

00310288 <_ZN9Character16loadBloodObjectsEPKcS1_>:
  310288:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  31028a:	4c13      	ldr	r4, [pc, #76]	(3102d8 <_ZN9Character16loadBloodObjectsEPKcS1_+0x50>)
  31028c:	4b13      	ldr	r3, [pc, #76]	(3102dc <_ZN9Character16loadBloodObjectsEPKcS1_+0x54>)
  31028e:	1c06      	adds	r6, r0, #0
  310290:	447c      	add	r4, pc
  310292:	58e3      	ldr	r3, [r4, r3]
  310294:	1c0d      	adds	r5, r1, #0
  310296:	781b      	ldrb	r3, [r3, #0]
  310298:	2b00      	cmp	r3, #0
  31029a:	d01b      	beq.n	3102d4 <_ZN9Character16loadBloodObjectsEPKcS1_+0x4c>
  31029c:	f7a3 fb44 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3102a0:	1c07      	adds	r7, r0, #0
  3102a2:	f775 fabd 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  3102a6:	1c31      	adds	r1, r6, #0
  3102a8:	2208      	movs	r2, #8
  3102aa:	1c03      	adds	r3, r0, #0
  3102ac:	1c38      	adds	r0, r7, #0
  3102ae:	f7a3 ffd3 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  3102b2:	4b0b      	ldr	r3, [pc, #44]	(3102e0 <_ZN9Character16loadBloodObjectsEPKcS1_+0x58>)
  3102b4:	58e3      	ldr	r3, [r4, r3]
  3102b6:	6018      	str	r0, [r3, #0]
  3102b8:	f7a3 fb36 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3102bc:	1c06      	adds	r6, r0, #0
  3102be:	f775 faaf 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  3102c2:	1c29      	adds	r1, r5, #0
  3102c4:	1c03      	adds	r3, r0, #0
  3102c6:	2208      	movs	r2, #8
  3102c8:	1c30      	adds	r0, r6, #0
  3102ca:	f7a3 ffc5 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  3102ce:	4b05      	ldr	r3, [pc, #20]	(3102e4 <_ZN9Character16loadBloodObjectsEPKcS1_+0x5c>)
  3102d0:	58e3      	ldr	r3, [r4, r3]
  3102d2:	6018      	str	r0, [r3, #0]
  3102d4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3102d6:	46c0      	nop			(mov r8, r8)
  3102d8:	003638f4 	.word	0x003638f4
  3102dc:	000022a8 	.word	0x000022a8
  3102e0:	00002a9c 	.word	0x00002a9c
  3102e4:	00002a98 	.word	0x00002a98
