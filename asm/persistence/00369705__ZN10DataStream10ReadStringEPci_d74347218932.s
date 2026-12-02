/* _ZN10DataStream10ReadStringEPci
 * DataStream::ReadString(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63609
 * Address: 0x00369705  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63609
 * Status: analysis listing
 */

00369704 <_ZN10DataStream10ReadStringEPci>:
  369704:	b570      	push	{r4, r5, r6, lr}
  369706:	1c05      	adds	r5, r0, #0
  369708:	1c0c      	adds	r4, r1, #0
  36970a:	f7ff ffab 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36970e:	682b      	ldr	r3, [r5, #0]
  369710:	1c06      	adds	r6, r0, #0
  369712:	1c32      	adds	r2, r6, #0
  369714:	1c28      	adds	r0, r5, #0
  369716:	68db      	ldr	r3, [r3, #12]
  369718:	1c21      	adds	r1, r4, #0
  36971a:	4798      	blx	r3
  36971c:	2300      	movs	r3, #0
  36971e:	55a3      	strb	r3, [r4, r6]
  369720:	1c20      	adds	r0, r4, #0
  369722:	bd70      	pop	{r4, r5, r6, pc}
