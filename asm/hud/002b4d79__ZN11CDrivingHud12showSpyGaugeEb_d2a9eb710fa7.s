/* _ZN11CDrivingHud12showSpyGaugeEb
 * CDrivingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65413
 * Address: 0x002b4d79  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65413
 * Status: analysis listing
 */

002b4d78 <_ZN11CDrivingHud12showSpyGaugeEb>:
  2b4d78:	b510      	push	{r4, lr}
  2b4d7a:	1c04      	adds	r4, r0, #0
  2b4d7c:	2900      	cmp	r1, #0
  2b4d7e:	d10a      	bne.n	2b4d96 <_ZN11CDrivingHud12showSpyGaugeEb+0x1e>
  2b4d80:	6902      	ldr	r2, [r0, #16]
  2b4d82:	23b0      	movs	r3, #176
  2b4d84:	58d0      	ldr	r0, [r2, r3]
  2b4d86:	6803      	ldr	r3, [r0, #0]
  2b4d88:	68db      	ldr	r3, [r3, #12]
  2b4d8a:	4798      	blx	r3
  2b4d8c:	68a2      	ldr	r2, [r4, #8]
  2b4d8e:	4b08      	ldr	r3, [pc, #32]	(2b4db0 <_ZN11CDrivingHud12showSpyGaugeEb+0x38>)
  2b4d90:	4013      	ands	r3, r2
  2b4d92:	60a3      	str	r3, [r4, #8]
  2b4d94:	bd10      	pop	{r4, pc}
  2b4d96:	6902      	ldr	r2, [r0, #16]
  2b4d98:	23b0      	movs	r3, #176
  2b4d9a:	58d0      	ldr	r0, [r2, r3]
  2b4d9c:	6803      	ldr	r3, [r0, #0]
  2b4d9e:	691b      	ldr	r3, [r3, #16]
  2b4da0:	4798      	blx	r3
  2b4da2:	68a2      	ldr	r2, [r4, #8]
  2b4da4:	2380      	movs	r3, #128
  2b4da6:	049b      	lsls	r3, r3, #18
  2b4da8:	4313      	orrs	r3, r2
  2b4daa:	60a3      	str	r3, [r4, #8]
  2b4dac:	e7f2      	b.n	2b4d94 <_ZN11CDrivingHud12showSpyGaugeEb+0x1c>
  2b4dae:	46c0      	nop			(mov r8, r8)
  2b4db0:	fdffffff 	.word	0xfdffffff
