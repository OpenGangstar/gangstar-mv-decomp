/* _ZN10FileStreamC1Ev
 * FileStream::FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56433
 * Address: 0x00369d9d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56433
 * Status: analysis listing
 */

00369d9c <_ZN10FileStreamC1Ev>:
  369d9c:	b570      	push	{r4, r5, r6, lr}
  369d9e:	4d07      	ldr	r5, [pc, #28]	(369dbc <_ZN10FileStreamC1Ev+0x20>)
  369da0:	1c04      	adds	r4, r0, #0
  369da2:	f000 f941 	bl	36a028 <_ZN6StreamC2Ev>
  369da6:	4b06      	ldr	r3, [pc, #24]	(369dc0 <_ZN10FileStreamC1Ev+0x24>)
  369da8:	447d      	add	r5, pc
  369daa:	1c20      	adds	r0, r4, #0
  369dac:	58eb      	ldr	r3, [r5, r3]
  369dae:	3008      	adds	r0, #8
  369db0:	3308      	adds	r3, #8
  369db2:	6023      	str	r3, [r4, #0]
  369db4:	f1a9 fa2e 	bl	513214 <_ZN3glf10FileStreamC1Ev>
  369db8:	1c20      	adds	r0, r4, #0
  369dba:	bd70      	pop	{r4, r5, r6, pc}
  369dbc:	00309ddc 	.word	0x00309ddc
  369dc0:	000030e8 	.word	0x000030e8
