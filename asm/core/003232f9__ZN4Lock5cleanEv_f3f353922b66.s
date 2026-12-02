/* _ZN4Lock5cleanEv
 * Lock::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58360
 * Address: 0x003232f9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58360
 * Status: analysis listing
 */

003232f8 <_ZN4Lock5cleanEv>:
  3232f8:	b570      	push	{r4, r5, r6, lr}
  3232fa:	4b08      	ldr	r3, [pc, #32]	(32331c <_ZN4Lock5cleanEv+0x24>)
  3232fc:	4a08      	ldr	r2, [pc, #32]	(323320 <_ZN4Lock5cleanEv+0x28>)
  3232fe:	447b      	add	r3, pc
  323300:	589d      	ldr	r5, [r3, r2]
  323302:	682c      	ldr	r4, [r5, #0]
  323304:	2c00      	cmp	r4, #0
  323306:	d008      	beq.n	32331a <_ZN4Lock5cleanEv+0x22>
  323308:	1c20      	adds	r0, r4, #0
  32330a:	300c      	adds	r0, #12
  32330c:	f760 fc5a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  323310:	1c20      	adds	r0, r4, #0
  323312:	f75e f887 	bl	281424 <_ZdlPv>
  323316:	2300      	movs	r3, #0
  323318:	602b      	str	r3, [r5, #0]
  32331a:	bd70      	pop	{r4, r5, r6, pc}
  32331c:	00350886 	.word	0x00350886
  323320:	00000844 	.word	0x00000844
