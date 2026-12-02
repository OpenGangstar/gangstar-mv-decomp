/* _ZN10DataStream8WriteUTFEPKc
 * DataStream::WriteUTF(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61607
 * Address: 0x00369891  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61607
 * Status: analysis listing
 */

00369890 <_ZN10DataStream8WriteUTFEPKc>:
  369890:	b570      	push	{r4, r5, r6, lr}
  369892:	1c04      	adds	r4, r0, #0
  369894:	1c08      	adds	r0, r1, #0
  369896:	1c0e      	adds	r6, r1, #0
  369898:	f714 edfa 	blx	27e490 <_stack+0x1fe490>
  36989c:	1c05      	adds	r5, r0, #0
  36989e:	1c29      	adds	r1, r5, #0
  3698a0:	1c20      	adds	r0, r4, #0
  3698a2:	f7ff ff3f 	bl	369724 <_ZN10DataStream10WriteShortEi>
  3698a6:	6823      	ldr	r3, [r4, #0]
  3698a8:	1c31      	adds	r1, r6, #0
  3698aa:	1c2a      	adds	r2, r5, #0
  3698ac:	691b      	ldr	r3, [r3, #16]
  3698ae:	1c20      	adds	r0, r4, #0
  3698b0:	4798      	blx	r3
  3698b2:	bd70      	pop	{r4, r5, r6, pc}
