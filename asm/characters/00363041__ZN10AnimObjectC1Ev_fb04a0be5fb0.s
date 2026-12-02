/* _ZN10AnimObjectC1Ev
 * AnimObject::AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55295
 * Address: 0x00363041  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55295
 * Status: analysis listing
 */

00363040 <_ZN10AnimObjectC1Ev>:
  363040:	b510      	push	{r4, lr}
  363042:	4b08      	ldr	r3, [pc, #32]	(363064 <_ZN10AnimObjectC1Ev+0x24>)
  363044:	4a08      	ldr	r2, [pc, #32]	(363068 <_ZN10AnimObjectC1Ev+0x28>)
  363046:	1c04      	adds	r4, r0, #0
  363048:	447b      	add	r3, pc
  36304a:	589a      	ldr	r2, [r3, r2]
  36304c:	2300      	movs	r3, #0
  36304e:	6283      	str	r3, [r0, #40]
  363050:	3208      	adds	r2, #8
  363052:	6002      	str	r2, [r0, #0]
  363054:	f7ff ffe4 	bl	363020 <_ZN10AnimObject5ResetEv>
  363058:	23fc      	movs	r3, #252
  36305a:	059b      	lsls	r3, r3, #22
  36305c:	1c20      	adds	r0, r4, #0
  36305e:	6263      	str	r3, [r4, #36]
  363060:	bd10      	pop	{r4, pc}
  363062:	46c0      	nop			(mov r8, r8)
  363064:	00310b3c 	.word	0x00310b3c
  363068:	000032e0 	.word	0x000032e0
