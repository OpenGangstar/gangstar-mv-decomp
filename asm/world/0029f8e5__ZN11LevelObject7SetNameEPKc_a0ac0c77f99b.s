/* _ZN11LevelObject7SetNameEPKc
 * LevelObject::SetName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52464
 * Address: 0x0029f8e5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52464
 * Status: analysis listing
 */

0029f8e4 <_ZN11LevelObject7SetNameEPKc>:
  29f8e4:	b570      	push	{r4, r5, r6, lr}
  29f8e6:	4c0d      	ldr	r4, [pc, #52]	(29f91c <_ZN11LevelObject7SetNameEPKc+0x38>)
  29f8e8:	1c05      	adds	r5, r0, #0
  29f8ea:	69c0      	ldr	r0, [r0, #28]
  29f8ec:	447c      	add	r4, pc
  29f8ee:	1c0e      	adds	r6, r1, #0
  29f8f0:	2800      	cmp	r0, #0
  29f8f2:	d001      	beq.n	29f8f8 <_ZN11LevelObject7SetNameEPKc+0x14>
  29f8f4:	f7e1 fd90 	bl	281418 <_ZdaPv>
  29f8f8:	2300      	movs	r3, #0
  29f8fa:	61eb      	str	r3, [r5, #28]
  29f8fc:	1c30      	adds	r0, r6, #0
  29f8fe:	f7de edc8 	blx	27e490 <_stack+0x1fe490>
  29f902:	4907      	ldr	r1, [pc, #28]	(29f920 <_ZN11LevelObject7SetNameEPKc+0x3c>)
  29f904:	4a07      	ldr	r2, [pc, #28]	(29f924 <_ZN11LevelObject7SetNameEPKc+0x40>)
  29f906:	2302      	movs	r3, #2
  29f908:	1861      	adds	r1, r4, r1
  29f90a:	3001      	adds	r0, #1
  29f90c:	f7e1 fe08 	bl	281520 <_Z11CustomAllocjPKcii>
  29f910:	1c31      	adds	r1, r6, #0
  29f912:	61e8      	str	r0, [r5, #28]
  29f914:	f7df e874 	blx	27ea00 <_stack+0x1fea00>
  29f918:	bd70      	pop	{r4, r5, r6, pc}
  29f91a:	46c0      	nop			(mov r8, r8)
  29f91c:	003d4298 	.word	0x003d4298
  29f920:	fff45860 	.word	0xfff45860
  29f924:	0000093c 	.word	0x0000093c
