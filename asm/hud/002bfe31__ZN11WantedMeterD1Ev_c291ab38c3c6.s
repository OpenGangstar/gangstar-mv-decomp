/* _ZN11WantedMeterD1Ev
 * WantedMeter::~WantedMeter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62115
 * Address: 0x002bfe31  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: WantedMeter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62115
 * Status: analysis listing
 */

002bfe30 <_ZN11WantedMeterD1Ev>:
  2bfe30:	b570      	push	{r4, r5, r6, lr}
  2bfe32:	4b0f      	ldr	r3, [pc, #60]	(2bfe70 <_ZN11WantedMeterD1Ev+0x40>)
  2bfe34:	4a0f      	ldr	r2, [pc, #60]	(2bfe74 <_ZN11WantedMeterD1Ev+0x44>)
  2bfe36:	1c06      	adds	r6, r0, #0
  2bfe38:	447b      	add	r3, pc
  2bfe3a:	589a      	ldr	r2, [r3, r2]
  2bfe3c:	2400      	movs	r4, #0
  2bfe3e:	1c13      	adds	r3, r2, #0
  2bfe40:	3308      	adds	r3, #8
  2bfe42:	6003      	str	r3, [r0, #0]
  2bfe44:	3270      	adds	r2, #112
  2bfe46:	334c      	adds	r3, #76
  2bfe48:	6043      	str	r3, [r0, #4]
  2bfe4a:	6082      	str	r2, [r0, #8]
  2bfe4c:	1933      	adds	r3, r6, r4
  2bfe4e:	6d9d      	ldr	r5, [r3, #88]
  2bfe50:	2d00      	cmp	r5, #0
  2bfe52:	d005      	beq.n	2bfe60 <_ZN11WantedMeterD1Ev+0x30>
  2bfe54:	1c28      	adds	r0, r5, #0
  2bfe56:	f0a3 f92f 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bfe5a:	1c28      	adds	r0, r5, #0
  2bfe5c:	f7c1 fae2 	bl	281424 <_ZdlPv>
  2bfe60:	3404      	adds	r4, #4
  2bfe62:	2c14      	cmp	r4, #20
  2bfe64:	d1f2      	bne.n	2bfe4c <_ZN11WantedMeterD1Ev+0x1c>
  2bfe66:	1c30      	adds	r0, r6, #0
  2bfe68:	f7fa fcec 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bfe6c:	1c30      	adds	r0, r6, #0
  2bfe6e:	bd70      	pop	{r4, r5, r6, pc}
  2bfe70:	003b3d4c 	.word	0x003b3d4c
  2bfe74:	00000fe4 	.word	0x00000fe4
