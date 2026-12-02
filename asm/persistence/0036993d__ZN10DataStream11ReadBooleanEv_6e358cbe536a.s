/* _ZN10DataStream11ReadBooleanEv
 * DataStream::ReadBoolean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67561
 * Address: 0x0036993d  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67561
 * Status: analysis listing
 */

0036993c <_ZN10DataStream11ReadBooleanEv>:
  36993c:	b510      	push	{r4, lr}
  36993e:	6880      	ldr	r0, [r0, #8]
  369940:	f000 fb92 	bl	36a068 <_ZN6Stream4ReadEv>
  369944:	0600      	lsls	r0, r0, #24
  369946:	1e43      	subs	r3, r0, #1
  369948:	4198      	sbcs	r0, r3
  36994a:	bd10      	pop	{r4, pc}
