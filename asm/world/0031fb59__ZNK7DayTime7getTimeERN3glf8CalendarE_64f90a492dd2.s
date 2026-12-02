/* _ZNK7DayTime7getTimeERN3glf8CalendarE
 * DayTime::getTime(glf::Calendar&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57021
 * Address: 0x0031fb59  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57021
 * Status: analysis listing
 */

0031fb58 <_ZNK7DayTime7getTimeERN3glf8CalendarE>:
  31fb58:	b570      	push	{r4, r5, r6, lr}
  31fb5a:	2300      	movs	r3, #0
  31fb5c:	600b      	str	r3, [r1, #0]
  31fb5e:	618b      	str	r3, [r1, #24]
  31fb60:	61cb      	str	r3, [r1, #28]
  31fb62:	620b      	str	r3, [r1, #32]
  31fb64:	1c0c      	adds	r4, r1, #0
  31fb66:	1c05      	adds	r5, r0, #0
  31fb68:	f7ff ffde 	bl	31fb28 <_ZNK7DayTime7getHourEv>
  31fb6c:	4b13      	ldr	r3, [pc, #76]	(31fbbc <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x64>)
  31fb6e:	4a12      	ldr	r2, [pc, #72]	(31fbb8 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x60>)
  31fb70:	60a0      	str	r0, [r4, #8]
  31fb72:	68a8      	ldr	r0, [r5, #8]
  31fb74:	68e9      	ldr	r1, [r5, #12]
  31fb76:	f75e ed46 	blx	27e604 <_stack+0x1fe604>
  31fb7a:	1c10      	adds	r0, r2, #0
  31fb7c:	1c19      	adds	r1, r3, #0
  31fb7e:	4a10      	ldr	r2, [pc, #64]	(31fbc0 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x68>)
  31fb80:	4b10      	ldr	r3, [pc, #64]	(31fbc4 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x6c>)
  31fb82:	f75e ed40 	blx	27e604 <_stack+0x1fe604>
  31fb86:	4a0e      	ldr	r2, [pc, #56]	(31fbc0 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x68>)
  31fb88:	4b0e      	ldr	r3, [pc, #56]	(31fbc4 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x6c>)
  31fb8a:	60e0      	str	r0, [r4, #12]
  31fb8c:	68a8      	ldr	r0, [r5, #8]
  31fb8e:	68e9      	ldr	r1, [r5, #12]
  31fb90:	f75e ed38 	blx	27e604 <_stack+0x1fe604>
  31fb94:	1c10      	adds	r0, r2, #0
  31fb96:	1c19      	adds	r1, r3, #0
  31fb98:	4a0b      	ldr	r2, [pc, #44]	(31fbc8 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x70>)
  31fb9a:	4b0c      	ldr	r3, [pc, #48]	(31fbcc <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x74>)
  31fb9c:	f75e ed32 	blx	27e604 <_stack+0x1fe604>
  31fba0:	4a09      	ldr	r2, [pc, #36]	(31fbc8 <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x70>)
  31fba2:	4b0a      	ldr	r3, [pc, #40]	(31fbcc <_ZNK7DayTime7getTimeERN3glf8CalendarE+0x74>)
  31fba4:	6120      	str	r0, [r4, #16]
  31fba6:	68a8      	ldr	r0, [r5, #8]
  31fba8:	68e9      	ldr	r1, [r5, #12]
  31fbaa:	f75e ed2c 	blx	27e604 <_stack+0x1fe604>
  31fbae:	6162      	str	r2, [r4, #20]
  31fbb0:	bd70      	pop	{r4, r5, r6, pc}
  31fbb2:	46c0      	nop			(mov r8, r8)
  31fbb4:	46c0      	nop			(mov r8, r8)
  31fbb6:	46c0      	nop			(mov r8, r8)
  31fbb8:	0036ee80 	.word	0x0036ee80
  31fbbc:	00000000 	.word	0x00000000
  31fbc0:	0000ea60 	.word	0x0000ea60
  31fbc4:	00000000 	.word	0x00000000
  31fbc8:	000003e8 	.word	0x000003e8
  31fbcc:	00000000 	.word	0x00000000
