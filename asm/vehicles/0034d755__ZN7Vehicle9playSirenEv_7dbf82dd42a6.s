/* _ZN7Vehicle9playSirenEv
 * Vehicle::playSiren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46979
 * Address: 0x0034d755  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46979
 * Status: analysis listing
 */

0034d754 <_ZN7Vehicle9playSirenEv>:
  34d754:	b5f0      	push	{r4, r5, r6, r7, lr}
  34d756:	4647      	mov	r7, r8
  34d758:	b480      	push	{r7}
  34d75a:	b08a      	sub	sp, #40
  34d75c:	1c05      	adds	r5, r0, #0
  34d75e:	f737 fc1d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34d762:	682b      	ldr	r3, [r5, #0]
  34d764:	af07      	add	r7, sp, #28
  34d766:	1c06      	adds	r6, r0, #0
  34d768:	1c29      	adds	r1, r5, #0
  34d76a:	1c38      	adds	r0, r7, #0
  34d76c:	6ddb      	ldr	r3, [r3, #92]
  34d76e:	4798      	blx	r3
  34d770:	249f      	movs	r4, #159
  34d772:	23fa      	movs	r3, #250
  34d774:	00a4      	lsls	r4, r4, #2
  34d776:	2101      	movs	r1, #1
  34d778:	00db      	lsls	r3, r3, #3
  34d77a:	22fe      	movs	r2, #254
  34d77c:	5531      	strb	r1, [r6, r4]
  34d77e:	0592      	lsls	r2, r2, #22
  34d780:	9301      	str	r3, [sp, #4]
  34d782:	2300      	movs	r3, #0
  34d784:	4698      	mov	r8, r3
  34d786:	9200      	str	r2, [sp, #0]
  34d788:	9102      	str	r1, [sp, #8]
  34d78a:	9203      	str	r2, [sp, #12]
  34d78c:	9304      	str	r3, [sp, #16]
  34d78e:	1c30      	adds	r0, r6, #0
  34d790:	1c3a      	adds	r2, r7, #0
  34d792:	2173      	movs	r1, #115
  34d794:	2301      	movs	r3, #1
  34d796:	f022 fedf 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  34d79a:	4643      	mov	r3, r8
  34d79c:	5533      	strb	r3, [r6, r4]
  34d79e:	23eb      	movs	r3, #235
  34d7a0:	009b      	lsls	r3, r3, #2
  34d7a2:	b00a      	add	sp, #40
  34d7a4:	50e8      	str	r0, [r5, r3]
  34d7a6:	bc04      	pop	{r2}
  34d7a8:	4690      	mov	r8, r2
  34d7aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
