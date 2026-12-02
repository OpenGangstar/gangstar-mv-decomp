/* _ZN9ResStreamC2EPKci
 * ResStream::ResStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52224
 * Address: 0x00369f3d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52224
 * Status: analysis listing
 */

00369f3c <_ZN9ResStreamC2EPKci>:
  369f3c:	b5f0      	push	{r4, r5, r6, r7, lr}
  369f3e:	b083      	sub	sp, #12
  369f40:	4d0d      	ldr	r5, [pc, #52]	(369f78 <_ZN9ResStreamC2EPKci+0x3c>)
  369f42:	1c04      	adds	r4, r0, #0
  369f44:	1c17      	adds	r7, r2, #0
  369f46:	1c0e      	adds	r6, r1, #0
  369f48:	f7ff fb1c 	bl	369584 <_ZN12BufferStreamC2Ev>
  369f4c:	4b0b      	ldr	r3, [pc, #44]	(369f7c <_ZN9ResStreamC2EPKci+0x40>)
  369f4e:	447d      	add	r5, pc
  369f50:	1c30      	adds	r0, r6, #0
  369f52:	58eb      	ldr	r3, [r5, r3]
  369f54:	a901      	add	r1, sp, #4
  369f56:	3308      	adds	r3, #8
  369f58:	6023      	str	r3, [r4, #0]
  369f5a:	f7ff feb9 	bl	369cd0 <_ZN10FileStream4LoadEPKcPi>
  369f5e:	1c39      	adds	r1, r7, #0
  369f60:	1c03      	adds	r3, r0, #0
  369f62:	9a01      	ldr	r2, [sp, #4]
  369f64:	1c20      	adds	r0, r4, #0
  369f66:	f7ff f9dd 	bl	369324 <_ZN12BufferStream4OpenEiiPv>
  369f6a:	4b05      	ldr	r3, [pc, #20]	(369f80 <_ZN9ResStreamC2EPKci+0x44>)
  369f6c:	2201      	movs	r2, #1
  369f6e:	b003      	add	sp, #12
  369f70:	1c20      	adds	r0, r4, #0
  369f72:	54e2      	strb	r2, [r4, r3]
  369f74:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369f76:	46c0      	nop			(mov r8, r8)
  369f78:	00309c36 	.word	0x00309c36
  369f7c:	00002498 	.word	0x00002498
  369f80:	0000041d 	.word	0x0000041d
