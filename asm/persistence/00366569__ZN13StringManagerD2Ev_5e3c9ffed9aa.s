/* _ZN13StringManagerD2Ev
 * StringManager::~StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52108
 * Address: 0x00366569  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52108
 * Status: analysis listing
 */

00366568 <_ZN13StringManagerD2Ev>:
  366568:	b570      	push	{r4, r5, r6, lr}
  36656a:	4b08      	ldr	r3, [pc, #32]	(36658c <_ZN13StringManagerD2Ev+0x24>)
  36656c:	4a08      	ldr	r2, [pc, #32]	(366590 <_ZN13StringManagerD2Ev+0x28>)
  36656e:	1c05      	adds	r5, r0, #0
  366570:	447b      	add	r3, pc
  366572:	589a      	ldr	r2, [r3, r2]
  366574:	2400      	movs	r4, #0
  366576:	3208      	adds	r2, #8
  366578:	6002      	str	r2, [r0, #0]
  36657a:	1c21      	adds	r1, r4, #0
  36657c:	1c28      	adds	r0, r5, #0
  36657e:	3401      	adds	r4, #1
  366580:	f7ff ffca 	bl	366518 <_ZN13StringManager10unloadPackEj>
  366584:	2c08      	cmp	r4, #8
  366586:	d1f8      	bne.n	36657a <_ZN13StringManagerD2Ev+0x12>
  366588:	1c28      	adds	r0, r5, #0
  36658a:	bd70      	pop	{r4, r5, r6, pc}
  36658c:	0030d614 	.word	0x0030d614
  366590:	00000864 	.word	0x00000864
