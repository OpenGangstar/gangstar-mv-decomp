/* _ZN9Character15loadFireObjectsEPKc
 * Character::loadFireObjects(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64547
 * Address: 0x003100ad  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64547
 * Status: analysis listing
 */

003100ac <_ZN9Character15loadFireObjectsEPKc>:
  3100ac:	b570      	push	{r4, r5, r6, lr}
  3100ae:	4b09      	ldr	r3, [pc, #36]	(3100d4 <_ZN9Character15loadFireObjectsEPKc+0x28>)
  3100b0:	4a09      	ldr	r2, [pc, #36]	(3100d8 <_ZN9Character15loadFireObjectsEPKc+0x2c>)
  3100b2:	1c04      	adds	r4, r0, #0
  3100b4:	447b      	add	r3, pc
  3100b6:	589b      	ldr	r3, [r3, r2]
  3100b8:	1c0d      	adds	r5, r1, #0
  3100ba:	781b      	ldrb	r3, [r3, #0]
  3100bc:	2b00      	cmp	r3, #0
  3100be:	d008      	beq.n	3100d2 <_ZN9Character15loadFireObjectsEPKc+0x26>
  3100c0:	f7a3 fc32 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3100c4:	2300      	movs	r3, #0
  3100c6:	1c29      	adds	r1, r5, #0
  3100c8:	2208      	movs	r2, #8
  3100ca:	f7a4 f8c5 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  3100ce:	4b03      	ldr	r3, [pc, #12]	(3100dc <_ZN9Character15loadFireObjectsEPKc+0x30>)
  3100d0:	50e0      	str	r0, [r4, r3]
  3100d2:	bd70      	pop	{r4, r5, r6, pc}
  3100d4:	00363ad0 	.word	0x00363ad0
  3100d8:	00001da4 	.word	0x00001da4
  3100dc:	0000066c 	.word	0x0000066c
