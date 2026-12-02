/* _ZN15BehaviorManager12loadBehaviorEP11IFileStream
 * BehaviorManager::loadBehavior(IFileStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47488
 * Address: 0x002c97a9  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47488
 * Status: analysis listing
 */

002c97a8 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream>:
  2c97a8:	b530      	push	{r4, r5, lr}
  2c97aa:	4d10      	ldr	r5, [pc, #64]	(2c97ec <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x44>)
  2c97ac:	4a10      	ldr	r2, [pc, #64]	(2c97f0 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x48>)
  2c97ae:	b08f      	sub	sp, #60
  2c97b0:	447d      	add	r5, pc
  2c97b2:	58aa      	ldr	r2, [r5, r2]
  2c97b4:	2300      	movs	r3, #0
  2c97b6:	4668      	mov	r0, sp
  2c97b8:	3208      	adds	r2, #8
  2c97ba:	9303      	str	r3, [sp, #12]
  2c97bc:	9200      	str	r2, [sp, #0]
  2c97be:	9305      	str	r3, [sp, #20]
  2c97c0:	9308      	str	r3, [sp, #32]
  2c97c2:	930a      	str	r3, [sp, #40]
  2c97c4:	f7ff fd92 	bl	2c92ec <_ZN4Data8Behavior4readEP11IStreamBase>
  2c97c8:	490a      	ldr	r1, [pc, #40]	(2c97f4 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x4c>)
  2c97ca:	2279      	movs	r2, #121
  2c97cc:	2301      	movs	r3, #1
  2c97ce:	1869      	adds	r1, r5, r1
  2c97d0:	2040      	movs	r0, #64
  2c97d2:	f7b7 fea5 	bl	281520 <_Z11CustomAllocjPKcii>
  2c97d6:	4669      	mov	r1, sp
  2c97d8:	1c05      	adds	r5, r0, #0
  2c97da:	f7ff f91b 	bl	2c8a14 <_ZN8BehaviorC1ERKN4Data8BehaviorE>
  2c97de:	4668      	mov	r0, sp
  2c97e0:	f7ff fcc6 	bl	2c9170 <_ZN4Data8BehaviorD1Ev>
  2c97e4:	b00f      	add	sp, #60
  2c97e6:	1c28      	adds	r0, r5, #0
  2c97e8:	bd30      	pop	{r4, r5, pc}
  2c97ea:	46c0      	nop			(mov r8, r8)
  2c97ec:	003aa3d4 	.word	0x003aa3d4
  2c97f0:	0000258c 	.word	0x0000258c
  2c97f4:	fff46ccc 	.word	0xfff46ccc
