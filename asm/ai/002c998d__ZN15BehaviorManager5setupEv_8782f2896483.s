/* _ZN15BehaviorManager5setupEv
 * BehaviorManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65503
 * Address: 0x002c998d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65503
 * Status: analysis listing
 */

002c998c <_ZN15BehaviorManager5setupEv>:
  2c998c:	b570      	push	{r4, r5, r6, lr}
  2c998e:	4c0c      	ldr	r4, [pc, #48]	(2c99c0 <_ZN15BehaviorManager5setupEv+0x34>)
  2c9990:	4b0c      	ldr	r3, [pc, #48]	(2c99c4 <_ZN15BehaviorManager5setupEv+0x38>)
  2c9992:	447c      	add	r4, pc
  2c9994:	58e5      	ldr	r5, [r4, r3]
  2c9996:	682b      	ldr	r3, [r5, #0]
  2c9998:	2b00      	cmp	r3, #0
  2c999a:	d000      	beq.n	2c999e <_ZN15BehaviorManager5setupEv+0x12>
  2c999c:	bd70      	pop	{r4, r5, r6, pc}
  2c999e:	490a      	ldr	r1, [pc, #40]	(2c99c8 <_ZN15BehaviorManager5setupEv+0x3c>)
  2c99a0:	222b      	movs	r2, #43
  2c99a2:	2301      	movs	r3, #1
  2c99a4:	1861      	adds	r1, r4, r1
  2c99a6:	2008      	movs	r0, #8
  2c99a8:	f7b7 fdba 	bl	281520 <_Z11CustomAllocjPKcii>
  2c99ac:	1c06      	adds	r6, r0, #0
  2c99ae:	f7ff fb3b 	bl	2c9028 <_ZN15BehaviorManagerC1Ev>
  2c99b2:	4906      	ldr	r1, [pc, #24]	(2c99cc <_ZN15BehaviorManager5setupEv+0x40>)
  2c99b4:	602e      	str	r6, [r5, #0]
  2c99b6:	1c30      	adds	r0, r6, #0
  2c99b8:	1861      	adds	r1, r4, r1
  2c99ba:	f7ff ff1d 	bl	2c97f8 <_ZN15BehaviorManager4loadEPKc>
  2c99be:	e7ed      	b.n	2c999c <_ZN15BehaviorManager5setupEv+0x10>
  2c99c0:	003aa1f2 	.word	0x003aa1f2
  2c99c4:	000029c4 	.word	0x000029c4
  2c99c8:	fff46ccc 	.word	0xfff46ccc
  2c99cc:	fff46d3c 	.word	0xfff46d3c
