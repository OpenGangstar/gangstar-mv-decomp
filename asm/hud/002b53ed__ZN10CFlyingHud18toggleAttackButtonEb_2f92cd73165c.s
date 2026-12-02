/* _ZN10CFlyingHud18toggleAttackButtonEb
 * CFlyingHud::toggleAttackButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66188
 * Address: 0x002b53ed  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66188
 * Status: analysis listing
 */

002b53ec <_ZN10CFlyingHud18toggleAttackButtonEb>:
  2b53ec:	b510      	push	{r4, lr}
  2b53ee:	7903      	ldrb	r3, [r0, #4]
  2b53f0:	2b00      	cmp	r3, #0
  2b53f2:	d00a      	beq.n	2b540a <_ZN10CFlyingHud18toggleAttackButtonEb+0x1e>
  2b53f4:	2900      	cmp	r1, #0
  2b53f6:	d109      	bne.n	2b540c <_ZN10CFlyingHud18toggleAttackButtonEb+0x20>
  2b53f8:	6882      	ldr	r2, [r0, #8]
  2b53fa:	4b0a      	ldr	r3, [pc, #40]	(2b5424 <_ZN10CFlyingHud18toggleAttackButtonEb+0x38>)
  2b53fc:	4013      	ands	r3, r2
  2b53fe:	6083      	str	r3, [r0, #8]
  2b5400:	6903      	ldr	r3, [r0, #16]
  2b5402:	6e18      	ldr	r0, [r3, #96]
  2b5404:	6803      	ldr	r3, [r0, #0]
  2b5406:	68db      	ldr	r3, [r3, #12]
  2b5408:	4798      	blx	r3
  2b540a:	bd10      	pop	{r4, pc}
  2b540c:	6882      	ldr	r2, [r0, #8]
  2b540e:	2380      	movs	r3, #128
  2b5410:	025b      	lsls	r3, r3, #9
  2b5412:	4313      	orrs	r3, r2
  2b5414:	6083      	str	r3, [r0, #8]
  2b5416:	6903      	ldr	r3, [r0, #16]
  2b5418:	6e18      	ldr	r0, [r3, #96]
  2b541a:	6803      	ldr	r3, [r0, #0]
  2b541c:	691b      	ldr	r3, [r3, #16]
  2b541e:	4798      	blx	r3
  2b5420:	e7f3      	b.n	2b540a <_ZN10CFlyingHud18toggleAttackButtonEb+0x1e>
  2b5422:	46c0      	nop			(mov r8, r8)
  2b5424:	fffeffff 	.word	0xfffeffff
