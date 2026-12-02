/* _ZN11SideMission11updateTimerEi
 * SideMission::updateTimer(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67129
 * Address: 0x002e3901  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67129
 * Status: analysis listing
 */

002e3900 <_ZN11SideMission11updateTimerEi>:
  2e3900:	b510      	push	{r4, lr}
  2e3902:	68c3      	ldr	r3, [r0, #12]
  2e3904:	4a06      	ldr	r2, [pc, #24]	(2e3920 <_ZN11SideMission11updateTimerEi+0x20>)
  2e3906:	4293      	cmp	r3, r2
  2e3908:	d003      	beq.n	2e3912 <_ZN11SideMission11updateTimerEi+0x12>
  2e390a:	1a5b      	subs	r3, r3, r1
  2e390c:	60c3      	str	r3, [r0, #12]
  2e390e:	2b00      	cmp	r3, #0
  2e3910:	dd00      	ble.n	2e3914 <_ZN11SideMission11updateTimerEi+0x14>
  2e3912:	bd10      	pop	{r4, pc}
  2e3914:	2302      	movs	r3, #2
  2e3916:	6143      	str	r3, [r0, #20]
  2e3918:	2101      	movs	r1, #1
  2e391a:	f7ff ff4f 	bl	2e37bc <_ZN11SideMission4stopEb>
  2e391e:	e7f8      	b.n	2e3912 <_ZN11SideMission11updateTimerEi+0x12>
  2e3920:	ffffd8f1 	.word	0xffffd8f1
