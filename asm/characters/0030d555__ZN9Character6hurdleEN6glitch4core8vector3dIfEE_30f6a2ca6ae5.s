/* _ZN9Character6hurdleEN6glitch4core8vector3dIfEE
 * Character::hurdle(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49172
 * Address: 0x0030d555  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49172
 * Status: analysis listing
 */

0030d554 <_ZN9Character6hurdleEN6glitch4core8vector3dIfEE>:
  30d554:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d556:	4647      	mov	r7, r8
  30d558:	b480      	push	{r7}
  30d55a:	6803      	ldr	r3, [r0, #0]
  30d55c:	b086      	sub	sp, #24
  30d55e:	1c04      	adds	r4, r0, #0
  30d560:	ad03      	add	r5, sp, #12
  30d562:	1c0e      	adds	r6, r1, #0
  30d564:	6ddb      	ldr	r3, [r3, #92]
  30d566:	1c28      	adds	r0, r5, #0
  30d568:	1c21      	adds	r1, r4, #0
  30d56a:	4798      	blx	r3
  30d56c:	6871      	ldr	r1, [r6, #4]
  30d56e:	6868      	ldr	r0, [r5, #4]
  30d570:	f771 e998 	blx	27e8a4 <_stack+0x1fe8a4>
  30d574:	68b1      	ldr	r1, [r6, #8]
  30d576:	4680      	mov	r8, r0
  30d578:	68a8      	ldr	r0, [r5, #8]
  30d57a:	f771 e994 	blx	27e8a4 <_stack+0x1fe8a4>
  30d57e:	6831      	ldr	r1, [r6, #0]
  30d580:	1c07      	adds	r7, r0, #0
  30d582:	9803      	ldr	r0, [sp, #12]
  30d584:	f771 e98e 	blx	27e8a4 <_stack+0x1fe8a4>
  30d588:	466d      	mov	r5, sp
  30d58a:	4643      	mov	r3, r8
  30d58c:	9000      	str	r0, [sp, #0]
  30d58e:	4669      	mov	r1, sp
  30d590:	1c20      	adds	r0, r4, #0
  30d592:	2200      	movs	r2, #0
  30d594:	606b      	str	r3, [r5, #4]
  30d596:	60af      	str	r7, [r5, #8]
  30d598:	f7ff fefc 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  30d59c:	4b03      	ldr	r3, [pc, #12]	(30d5ac <_ZN9Character6hurdleEN6glitch4core8vector3dIfEE+0x58>)
  30d59e:	2201      	movs	r2, #1
  30d5a0:	b006      	add	sp, #24
  30d5a2:	54e2      	strb	r2, [r4, r3]
  30d5a4:	bc04      	pop	{r2}
  30d5a6:	4690      	mov	r8, r2
  30d5a8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d5aa:	46c0      	nop			(mov r8, r8)
  30d5ac:	00000455 	.word	0x00000455
