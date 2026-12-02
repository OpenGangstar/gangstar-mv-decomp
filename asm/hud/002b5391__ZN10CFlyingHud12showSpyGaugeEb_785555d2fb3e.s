/* _ZN10CFlyingHud12showSpyGaugeEb
 * CFlyingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65785
 * Address: 0x002b5391  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65785
 * Status: analysis listing
 */

002b5390 <_ZN10CFlyingHud12showSpyGaugeEb>:
  2b5390:	b510      	push	{r4, lr}
  2b5392:	1c04      	adds	r4, r0, #0
  2b5394:	2900      	cmp	r1, #0
  2b5396:	d10a      	bne.n	2b53ae <_ZN10CFlyingHud12showSpyGaugeEb+0x1e>
  2b5398:	6902      	ldr	r2, [r0, #16]
  2b539a:	23b0      	movs	r3, #176
  2b539c:	58d0      	ldr	r0, [r2, r3]
  2b539e:	6803      	ldr	r3, [r0, #0]
  2b53a0:	68db      	ldr	r3, [r3, #12]
  2b53a2:	4798      	blx	r3
  2b53a4:	68a2      	ldr	r2, [r4, #8]
  2b53a6:	4b08      	ldr	r3, [pc, #32]	(2b53c8 <_ZN10CFlyingHud12showSpyGaugeEb+0x38>)
  2b53a8:	4013      	ands	r3, r2
  2b53aa:	60a3      	str	r3, [r4, #8]
  2b53ac:	bd10      	pop	{r4, pc}
  2b53ae:	6902      	ldr	r2, [r0, #16]
  2b53b0:	23b0      	movs	r3, #176
  2b53b2:	58d0      	ldr	r0, [r2, r3]
  2b53b4:	6803      	ldr	r3, [r0, #0]
  2b53b6:	691b      	ldr	r3, [r3, #16]
  2b53b8:	4798      	blx	r3
  2b53ba:	68a2      	ldr	r2, [r4, #8]
  2b53bc:	2380      	movs	r3, #128
  2b53be:	049b      	lsls	r3, r3, #18
  2b53c0:	4313      	orrs	r3, r2
  2b53c2:	60a3      	str	r3, [r4, #8]
  2b53c4:	e7f2      	b.n	2b53ac <_ZN10CFlyingHud12showSpyGaugeEb+0x1c>
  2b53c6:	46c0      	nop			(mov r8, r8)
  2b53c8:	fdffffff 	.word	0xfdffffff
