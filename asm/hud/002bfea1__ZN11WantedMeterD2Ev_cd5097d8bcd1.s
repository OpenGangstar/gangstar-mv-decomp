/* _ZN11WantedMeterD2Ev
 * WantedMeter::~WantedMeter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64079
 * Address: 0x002bfea1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: WantedMeter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64079
 * Status: analysis listing
 */

002bfea0 <_ZN11WantedMeterD2Ev>:
  2bfea0:	b570      	push	{r4, r5, r6, lr}
  2bfea2:	4b0f      	ldr	r3, [pc, #60]	(2bfee0 <_ZN11WantedMeterD2Ev+0x40>)
  2bfea4:	4a0f      	ldr	r2, [pc, #60]	(2bfee4 <_ZN11WantedMeterD2Ev+0x44>)
  2bfea6:	1c06      	adds	r6, r0, #0
  2bfea8:	447b      	add	r3, pc
  2bfeaa:	589a      	ldr	r2, [r3, r2]
  2bfeac:	2400      	movs	r4, #0
  2bfeae:	1c13      	adds	r3, r2, #0
  2bfeb0:	3308      	adds	r3, #8
  2bfeb2:	6003      	str	r3, [r0, #0]
  2bfeb4:	3270      	adds	r2, #112
  2bfeb6:	334c      	adds	r3, #76
  2bfeb8:	6043      	str	r3, [r0, #4]
  2bfeba:	6082      	str	r2, [r0, #8]
  2bfebc:	1933      	adds	r3, r6, r4
  2bfebe:	6d9d      	ldr	r5, [r3, #88]
  2bfec0:	2d00      	cmp	r5, #0
  2bfec2:	d005      	beq.n	2bfed0 <_ZN11WantedMeterD2Ev+0x30>
  2bfec4:	1c28      	adds	r0, r5, #0
  2bfec6:	f0a3 f8f7 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bfeca:	1c28      	adds	r0, r5, #0
  2bfecc:	f7c1 faaa 	bl	281424 <_ZdlPv>
  2bfed0:	3404      	adds	r4, #4
  2bfed2:	2c14      	cmp	r4, #20
  2bfed4:	d1f2      	bne.n	2bfebc <_ZN11WantedMeterD2Ev+0x1c>
  2bfed6:	1c30      	adds	r0, r6, #0
  2bfed8:	f7fa fcb4 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bfedc:	1c30      	adds	r0, r6, #0
  2bfede:	bd70      	pop	{r4, r5, r6, pc}
  2bfee0:	003b3cdc 	.word	0x003b3cdc
  2bfee4:	00000fe4 	.word	0x00000fe4
