/* _Z8_GetTimev
 * _GetTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47865
 * Address: 0x00549471  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:_GetTime
 * Source file candidate: vox.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47865
 * Status: analysis listing
 */

00549470 <_Z8_GetTimev>:
  549470:	b530      	push	{r4, r5, lr}
  549472:	b083      	sub	sp, #12
  549474:	4668      	mov	r0, sp
  549476:	2100      	movs	r1, #0
  549478:	f535 ebb8 	blx	27ebec <_stack+0x1febec>
  54947c:	9801      	ldr	r0, [sp, #4]
  54947e:	f535 ee68 	blx	27f150 <_stack+0x1ff150>
  549482:	4b0a      	ldr	r3, [pc, #40]	(5494ac <_Z8_GetTimev+0x3c>)
  549484:	4a08      	ldr	r2, [pc, #32]	(5494a8 <_Z8_GetTimev+0x38>)
  549486:	f535 e9f0 	blx	27e868 <_stack+0x1fe868>
  54948a:	1c04      	adds	r4, r0, #0
  54948c:	9800      	ldr	r0, [sp, #0]
  54948e:	1c0d      	adds	r5, r1, #0
  549490:	f535 ee5e 	blx	27f150 <_stack+0x1ff150>
  549494:	1c02      	adds	r2, r0, #0
  549496:	1c0b      	adds	r3, r1, #0
  549498:	1c20      	adds	r0, r4, #0
  54949a:	1c29      	adds	r1, r5, #0
  54949c:	f535 ed62 	blx	27ef64 <_stack+0x1fef64>
  5494a0:	b003      	add	sp, #12
  5494a2:	bd30      	pop	{r4, r5, pc}
  5494a4:	46c0      	nop			(mov r8, r8)
  5494a6:	46c0      	nop			(mov r8, r8)
  5494a8:	00000000 	.word	0x00000000
  5494ac:	412e8480 	.word	0x412e8480
