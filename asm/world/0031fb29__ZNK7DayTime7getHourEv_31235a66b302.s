/* _ZNK7DayTime7getHourEv
 * DayTime::getHour() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63113
 * Address: 0x0031fb29  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63113
 * Status: analysis listing
 */

0031fb28 <_ZNK7DayTime7getHourEv>:
  31fb28:	b510      	push	{r4, lr}
  31fb2a:	68c1      	ldr	r1, [r0, #12]
  31fb2c:	6880      	ldr	r0, [r0, #8]
  31fb2e:	4b07      	ldr	r3, [pc, #28]	(31fb4c <_ZNK7DayTime7getHourEv+0x24>)
  31fb30:	4a05      	ldr	r2, [pc, #20]	(31fb48 <_ZNK7DayTime7getHourEv+0x20>)
  31fb32:	f75e ed68 	blx	27e604 <_stack+0x1fe604>
  31fb36:	1c10      	adds	r0, r2, #0
  31fb38:	1c19      	adds	r1, r3, #0
  31fb3a:	4a05      	ldr	r2, [pc, #20]	(31fb50 <_ZNK7DayTime7getHourEv+0x28>)
  31fb3c:	4b05      	ldr	r3, [pc, #20]	(31fb54 <_ZNK7DayTime7getHourEv+0x2c>)
  31fb3e:	f75e ed62 	blx	27e604 <_stack+0x1fe604>
  31fb42:	bd10      	pop	{r4, pc}
  31fb44:	46c0      	nop			(mov r8, r8)
  31fb46:	46c0      	nop			(mov r8, r8)
  31fb48:	05265c00 	.word	0x05265c00
  31fb4c:	00000000 	.word	0x00000000
  31fb50:	0036ee80 	.word	0x0036ee80
  31fb54:	00000000 	.word	0x00000000
