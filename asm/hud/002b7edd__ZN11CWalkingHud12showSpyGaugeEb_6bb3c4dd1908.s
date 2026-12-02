/* _ZN11CWalkingHud12showSpyGaugeEb
 * CWalkingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59453
 * Address: 0x002b7edd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59453
 * Status: analysis listing
 */

002b7edc <_ZN11CWalkingHud12showSpyGaugeEb>:
  2b7edc:	b510      	push	{r4, lr}
  2b7ede:	1c04      	adds	r4, r0, #0
  2b7ee0:	2900      	cmp	r1, #0
  2b7ee2:	d10a      	bne.n	2b7efa <_ZN11CWalkingHud12showSpyGaugeEb+0x1e>
  2b7ee4:	6902      	ldr	r2, [r0, #16]
  2b7ee6:	23b0      	movs	r3, #176
  2b7ee8:	58d0      	ldr	r0, [r2, r3]
  2b7eea:	6803      	ldr	r3, [r0, #0]
  2b7eec:	68db      	ldr	r3, [r3, #12]
  2b7eee:	4798      	blx	r3
  2b7ef0:	68a2      	ldr	r2, [r4, #8]
  2b7ef2:	4b08      	ldr	r3, [pc, #32]	(2b7f14 <_ZN11CWalkingHud12showSpyGaugeEb+0x38>)
  2b7ef4:	4013      	ands	r3, r2
  2b7ef6:	60a3      	str	r3, [r4, #8]
  2b7ef8:	bd10      	pop	{r4, pc}
  2b7efa:	6902      	ldr	r2, [r0, #16]
  2b7efc:	23b0      	movs	r3, #176
  2b7efe:	58d0      	ldr	r0, [r2, r3]
  2b7f00:	6803      	ldr	r3, [r0, #0]
  2b7f02:	691b      	ldr	r3, [r3, #16]
  2b7f04:	4798      	blx	r3
  2b7f06:	68a2      	ldr	r2, [r4, #8]
  2b7f08:	2380      	movs	r3, #128
  2b7f0a:	049b      	lsls	r3, r3, #18
  2b7f0c:	4313      	orrs	r3, r2
  2b7f0e:	60a3      	str	r3, [r4, #8]
  2b7f10:	e7f2      	b.n	2b7ef8 <_ZN11CWalkingHud12showSpyGaugeEb+0x1c>
  2b7f12:	46c0      	nop			(mov r8, r8)
  2b7f14:	fdffffff 	.word	0xfdffffff
