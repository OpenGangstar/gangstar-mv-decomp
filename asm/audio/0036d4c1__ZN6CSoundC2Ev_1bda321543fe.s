/* _ZN6CSoundC2Ev
 * CSound::CSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61062
 * Address: 0x0036d4c1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61062
 * Status: analysis listing
 */

0036d4c0 <_ZN6CSoundC2Ev>:
  36d4c0:	b530      	push	{r4, r5, lr}
  36d4c2:	4b11      	ldr	r3, [pc, #68]	(36d508 <_ZN6CSoundC2Ev+0x48>)
  36d4c4:	4911      	ldr	r1, [pc, #68]	(36d50c <_ZN6CSoundC2Ev+0x4c>)
  36d4c6:	4a12      	ldr	r2, [pc, #72]	(36d510 <_ZN6CSoundC2Ev+0x50>)
  36d4c8:	447b      	add	r3, pc
  36d4ca:	5859      	ldr	r1, [r3, r1]
  36d4cc:	589a      	ldr	r2, [r3, r2]
  36d4ce:	2401      	movs	r4, #1
  36d4d0:	4264      	negs	r4, r4
  36d4d2:	17e5      	asrs	r5, r4, #31
  36d4d4:	3108      	adds	r1, #8
  36d4d6:	6081      	str	r1, [r0, #8]
  36d4d8:	490e      	ldr	r1, [pc, #56]	(36d514 <_ZN6CSoundC2Ev+0x54>)
  36d4da:	3208      	adds	r2, #8
  36d4dc:	6002      	str	r2, [r0, #0]
  36d4de:	5859      	ldr	r1, [r3, r1]
  36d4e0:	2200      	movs	r2, #0
  36d4e2:	6104      	str	r4, [r0, #16]
  36d4e4:	6145      	str	r5, [r0, #20]
  36d4e6:	3108      	adds	r1, #8
  36d4e8:	6384      	str	r4, [r0, #56]
  36d4ea:	63c5      	str	r5, [r0, #60]
  36d4ec:	6182      	str	r2, [r0, #24]
  36d4ee:	61c2      	str	r2, [r0, #28]
  36d4f0:	6202      	str	r2, [r0, #32]
  36d4f2:	6242      	str	r2, [r0, #36]
  36d4f4:	6282      	str	r2, [r0, #40]
  36d4f6:	6402      	str	r2, [r0, #64]
  36d4f8:	6442      	str	r2, [r0, #68]
  36d4fa:	6482      	str	r2, [r0, #72]
  36d4fc:	64c2      	str	r2, [r0, #76]
  36d4fe:	6502      	str	r2, [r0, #80]
  36d500:	6301      	str	r1, [r0, #48]
  36d502:	6742      	str	r2, [r0, #116]
  36d504:	bd30      	pop	{r4, r5, pc}
  36d506:	46c0      	nop			(mov r8, r8)
  36d508:	003066bc 	.word	0x003066bc
  36d50c:	000012cc 	.word	0x000012cc
  36d510:	00000e6c 	.word	0x00000e6c
  36d514:	00002180 	.word	0x00002180
