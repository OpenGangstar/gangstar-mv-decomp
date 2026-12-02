/* _ZN11OptimTweaks10onSetValueERKSs
 * OptimTweaks::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70284
 * Address: 0x00284ee1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:OptimTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70284
 * Status: analysis listing
 */

00284ee0 <_ZN11OptimTweaks10onSetValueERKSs>:
  284ee0:	b510      	push	{r4, lr}
  284ee2:	4c08      	ldr	r4, [pc, #32]	(284f04 <_ZN11OptimTweaks10onSetValueERKSs+0x24>)
  284ee4:	1c08      	adds	r0, r1, #0
  284ee6:	4908      	ldr	r1, [pc, #32]	(284f08 <_ZN11OptimTweaks10onSetValueERKSs+0x28>)
  284ee8:	447c      	add	r4, pc
  284eea:	1861      	adds	r1, r4, r1
  284eec:	f7fe fed6 	bl	283c9c <_ZSteqIcSt11char_traitsIcESaIcEEbRKSbIT_T0_T1_EPKS3_>
  284ef0:	2800      	cmp	r0, #0
  284ef2:	d006      	beq.n	284f02 <_ZN11OptimTweaks10onSetValueERKSs+0x22>
  284ef4:	f7fd fa88 	bl	282408 <_ZN11Application11GetInstanceEv>
  284ef8:	4b04      	ldr	r3, [pc, #16]	(284f0c <_ZN11OptimTweaks10onSetValueERKSs+0x2c>)
  284efa:	58e3      	ldr	r3, [r4, r3]
  284efc:	7819      	ldrb	r1, [r3, #0]
  284efe:	f290 f901 	bl	515104 <_ZN3glf3App20EnableProfilerEventsEb>
  284f02:	bd10      	pop	{r4, pc}
  284f04:	003eec9c 	.word	0x003eec9c
  284f08:	fff43a34 	.word	0xfff43a34
  284f0c:	00003364 	.word	0x00003364
