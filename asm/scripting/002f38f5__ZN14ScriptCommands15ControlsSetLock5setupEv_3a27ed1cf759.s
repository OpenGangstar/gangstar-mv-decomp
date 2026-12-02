/* _ZN14ScriptCommands15ControlsSetLock5setupEv
 * ScriptCommands::ControlsSetLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60297
 * Address: 0x002f38f5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60297
 * Status: analysis listing
 */

002f38f4 <_ZN14ScriptCommands15ControlsSetLock5setupEv>:
  2f38f4:	b510      	push	{r4, lr}
  2f38f6:	7c03      	ldrb	r3, [r0, #16]
  2f38f8:	2b00      	cmp	r3, #0
  2f38fa:	d106      	bne.n	2f390a <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x16>
  2f38fc:	f78e fd84 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3900:	4b05      	ldr	r3, [pc, #20]	(2f3918 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x24>)
  2f3902:	58c0      	ldr	r0, [r0, r3]
  2f3904:	f7cd fc10 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  2f3908:	bd10      	pop	{r4, pc}
  2f390a:	f78e fd7d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f390e:	4b02      	ldr	r3, [pc, #8]	(2f3918 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x24>)
  2f3910:	58c0      	ldr	r0, [r0, r3]
  2f3912:	f7cd fc05 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2f3916:	e7f7      	b.n	2f3908 <_ZN14ScriptCommands15ControlsSetLock5setupEv+0x14>
  2f3918:	000179e4 	.word	0x000179e4
