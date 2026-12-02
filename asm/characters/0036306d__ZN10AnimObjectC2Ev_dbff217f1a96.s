/* _ZN10AnimObjectC2Ev
 * AnimObject::AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60204
 * Address: 0x0036306d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60204
 * Status: analysis listing
 */

0036306c <_ZN10AnimObjectC2Ev>:
  36306c:	b510      	push	{r4, lr}
  36306e:	4b08      	ldr	r3, [pc, #32]	(363090 <_ZN10AnimObjectC2Ev+0x24>)
  363070:	4a08      	ldr	r2, [pc, #32]	(363094 <_ZN10AnimObjectC2Ev+0x28>)
  363072:	1c04      	adds	r4, r0, #0
  363074:	447b      	add	r3, pc
  363076:	589a      	ldr	r2, [r3, r2]
  363078:	2300      	movs	r3, #0
  36307a:	6283      	str	r3, [r0, #40]
  36307c:	3208      	adds	r2, #8
  36307e:	6002      	str	r2, [r0, #0]
  363080:	f7ff ffce 	bl	363020 <_ZN10AnimObject5ResetEv>
  363084:	23fc      	movs	r3, #252
  363086:	059b      	lsls	r3, r3, #22
  363088:	1c20      	adds	r0, r4, #0
  36308a:	6263      	str	r3, [r4, #36]
  36308c:	bd10      	pop	{r4, pc}
  36308e:	46c0      	nop			(mov r8, r8)
  363090:	00310b10 	.word	0x00310b10
  363094:	000032e0 	.word	0x000032e0
