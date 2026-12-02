/* _ZNK7DayTime7getTimeEv
 * DayTime::getTime() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58773
 * Address: 0x0031fbd1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58773
 * Status: analysis listing
 */

0031fbd0 <_ZNK7DayTime7getTimeEv>:
  31fbd0:	b510      	push	{r4, lr}
  31fbd2:	68c1      	ldr	r1, [r0, #12]
  31fbd4:	6880      	ldr	r0, [r0, #8]
  31fbd6:	4b07      	ldr	r3, [pc, #28]	(31fbf4 <_ZNK7DayTime7getTimeEv+0x24>)
  31fbd8:	4a05      	ldr	r2, [pc, #20]	(31fbf0 <_ZNK7DayTime7getTimeEv+0x20>)
  31fbda:	f75e ed14 	blx	27e604 <_stack+0x1fe604>
  31fbde:	1c19      	adds	r1, r3, #0
  31fbe0:	1c10      	adds	r0, r2, #0
  31fbe2:	f75f ea08 	blx	27eff4 <_stack+0x1feff4>
  31fbe6:	4904      	ldr	r1, [pc, #16]	(31fbf8 <_ZNK7DayTime7getTimeEv+0x28>)
  31fbe8:	f75f ea64 	blx	27f0b4 <_stack+0x1ff0b4>
  31fbec:	bd10      	pop	{r4, pc}
  31fbee:	46c0      	nop			(mov r8, r8)
  31fbf0:	05265c00 	.word	0x05265c00
  31fbf4:	00000000 	.word	0x00000000
  31fbf8:	4a5bba00 	.word	0x4a5bba00
