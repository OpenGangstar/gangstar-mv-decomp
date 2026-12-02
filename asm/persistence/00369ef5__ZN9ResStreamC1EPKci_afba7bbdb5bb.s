/* _ZN9ResStreamC1EPKci
 * ResStream::ResStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46403
 * Address: 0x00369ef5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46403
 * Status: analysis listing
 */

00369ef4 <_ZN9ResStreamC1EPKci>:
  369ef4:	b5f0      	push	{r4, r5, r6, r7, lr}
  369ef6:	b083      	sub	sp, #12
  369ef8:	4d0d      	ldr	r5, [pc, #52]	(369f30 <_ZN9ResStreamC1EPKci+0x3c>)
  369efa:	1c04      	adds	r4, r0, #0
  369efc:	1c17      	adds	r7, r2, #0
  369efe:	1c0e      	adds	r6, r1, #0
  369f00:	f7ff fb40 	bl	369584 <_ZN12BufferStreamC2Ev>
  369f04:	4b0b      	ldr	r3, [pc, #44]	(369f34 <_ZN9ResStreamC1EPKci+0x40>)
  369f06:	447d      	add	r5, pc
  369f08:	1c30      	adds	r0, r6, #0
  369f0a:	58eb      	ldr	r3, [r5, r3]
  369f0c:	a901      	add	r1, sp, #4
  369f0e:	3308      	adds	r3, #8
  369f10:	6023      	str	r3, [r4, #0]
  369f12:	f7ff fedd 	bl	369cd0 <_ZN10FileStream4LoadEPKcPi>
  369f16:	1c39      	adds	r1, r7, #0
  369f18:	1c03      	adds	r3, r0, #0
  369f1a:	9a01      	ldr	r2, [sp, #4]
  369f1c:	1c20      	adds	r0, r4, #0
  369f1e:	f7ff fa01 	bl	369324 <_ZN12BufferStream4OpenEiiPv>
  369f22:	4b05      	ldr	r3, [pc, #20]	(369f38 <_ZN9ResStreamC1EPKci+0x44>)
  369f24:	2201      	movs	r2, #1
  369f26:	b003      	add	sp, #12
  369f28:	1c20      	adds	r0, r4, #0
  369f2a:	54e2      	strb	r2, [r4, r3]
  369f2c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369f2e:	46c0      	nop			(mov r8, r8)
  369f30:	00309c7e 	.word	0x00309c7e
  369f34:	00002498 	.word	0x00002498
  369f38:	0000041d 	.word	0x0000041d
