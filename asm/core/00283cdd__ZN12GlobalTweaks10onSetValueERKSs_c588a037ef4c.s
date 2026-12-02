/* _ZN12GlobalTweaks10onSetValueERKSs
 * GlobalTweaks::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50492
 * Address: 0x00283cdd  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50492
 * Status: analysis listing
 */

00283cdc <_ZN12GlobalTweaks10onSetValueERKSs>:
  283cdc:	b510      	push	{r4, lr}
  283cde:	4c0b      	ldr	r4, [pc, #44]	(283d0c <_ZN12GlobalTweaks10onSetValueERKSs+0x30>)
  283ce0:	1c08      	adds	r0, r1, #0
  283ce2:	490b      	ldr	r1, [pc, #44]	(283d10 <_ZN12GlobalTweaks10onSetValueERKSs+0x34>)
  283ce4:	447c      	add	r4, pc
  283ce6:	1861      	adds	r1, r4, r1
  283ce8:	f7ff ffd8 	bl	283c9c <_ZSteqIcSt11char_traitsIcESaIcEEbRKSbIT_T0_T1_EPKS3_>
  283cec:	2800      	cmp	r0, #0
  283cee:	d00b      	beq.n	283d08 <_ZN12GlobalTweaks10onSetValueERKSs+0x2c>
  283cf0:	4b08      	ldr	r3, [pc, #32]	(283d14 <_ZN12GlobalTweaks10onSetValueERKSs+0x38>)
  283cf2:	58e3      	ldr	r3, [r4, r3]
  283cf4:	781b      	ldrb	r3, [r3, #0]
  283cf6:	2b00      	cmp	r3, #0
  283cf8:	d006      	beq.n	283d08 <_ZN12GlobalTweaks10onSetValueERKSs+0x2c>
  283cfa:	4b07      	ldr	r3, [pc, #28]	(283d18 <_ZN12GlobalTweaks10onSetValueERKSs+0x3c>)
  283cfc:	58e3      	ldr	r3, [r4, r3]
  283cfe:	6818      	ldr	r0, [r3, #0]
  283d00:	2800      	cmp	r0, #0
  283d02:	dd01      	ble.n	283d08 <_ZN12GlobalTweaks10onSetValueERKSs+0x2c>
  283d04:	f0a9 fd3a 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  283d08:	bd10      	pop	{r4, pc}
  283d0a:	46c0      	nop			(mov r8, r8)
  283d0c:	003efea0 	.word	0x003efea0
  283d10:	fff43a04 	.word	0xfff43a04
  283d14:	00002d58 	.word	0x00002d58
  283d18:	000026ec 	.word	0x000026ec
