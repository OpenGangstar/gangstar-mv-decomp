/* _ZN6CSoundC1Ev
 * CSound::CSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51888
 * Address: 0x0036d519  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51888
 * Status: analysis listing
 */

0036d518 <_ZN6CSoundC1Ev>:
  36d518:	b530      	push	{r4, r5, lr}
  36d51a:	4b11      	ldr	r3, [pc, #68]	(36d560 <_ZN6CSoundC1Ev+0x48>)
  36d51c:	4911      	ldr	r1, [pc, #68]	(36d564 <_ZN6CSoundC1Ev+0x4c>)
  36d51e:	4a12      	ldr	r2, [pc, #72]	(36d568 <_ZN6CSoundC1Ev+0x50>)
  36d520:	447b      	add	r3, pc
  36d522:	5859      	ldr	r1, [r3, r1]
  36d524:	589a      	ldr	r2, [r3, r2]
  36d526:	2401      	movs	r4, #1
  36d528:	4264      	negs	r4, r4
  36d52a:	17e5      	asrs	r5, r4, #31
  36d52c:	3108      	adds	r1, #8
  36d52e:	6081      	str	r1, [r0, #8]
  36d530:	490e      	ldr	r1, [pc, #56]	(36d56c <_ZN6CSoundC1Ev+0x54>)
  36d532:	3208      	adds	r2, #8
  36d534:	6002      	str	r2, [r0, #0]
  36d536:	5859      	ldr	r1, [r3, r1]
  36d538:	2200      	movs	r2, #0
  36d53a:	6104      	str	r4, [r0, #16]
  36d53c:	6145      	str	r5, [r0, #20]
  36d53e:	3108      	adds	r1, #8
  36d540:	6384      	str	r4, [r0, #56]
  36d542:	63c5      	str	r5, [r0, #60]
  36d544:	6182      	str	r2, [r0, #24]
  36d546:	61c2      	str	r2, [r0, #28]
  36d548:	6202      	str	r2, [r0, #32]
  36d54a:	6242      	str	r2, [r0, #36]
  36d54c:	6282      	str	r2, [r0, #40]
  36d54e:	6402      	str	r2, [r0, #64]
  36d550:	6442      	str	r2, [r0, #68]
  36d552:	6482      	str	r2, [r0, #72]
  36d554:	64c2      	str	r2, [r0, #76]
  36d556:	6502      	str	r2, [r0, #80]
  36d558:	6301      	str	r1, [r0, #48]
  36d55a:	6742      	str	r2, [r0, #116]
  36d55c:	bd30      	pop	{r4, r5, pc}
  36d55e:	46c0      	nop			(mov r8, r8)
  36d560:	00306664 	.word	0x00306664
  36d564:	000012cc 	.word	0x000012cc
  36d568:	00000e6c 	.word	0x00000e6c
  36d56c:	00002180 	.word	0x00002180
