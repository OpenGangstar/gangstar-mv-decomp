/* _ZN12StateMachine11switchStateI8GSSplashEEPT_v
 * GSSplash* StateMachine::switchState<GSSplash>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63544
 * Address: 0x0029b06d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63544
 * Status: analysis listing
 */

0029b06c <_ZN12StateMachine11switchStateI8GSSplashEEPT_v>:
  29b06c:	b570      	push	{r4, r5, r6, lr}
  29b06e:	4b09      	ldr	r3, [pc, #36]	(29b094 <_ZN12StateMachine11switchStateI8GSSplashEEPT_v+0x28>)
  29b070:	4909      	ldr	r1, [pc, #36]	(29b098 <_ZN12StateMachine11switchStateI8GSSplashEEPT_v+0x2c>)
  29b072:	1c05      	adds	r5, r0, #0
  29b074:	447b      	add	r3, pc
  29b076:	1859      	adds	r1, r3, r1
  29b078:	2257      	movs	r2, #87
  29b07a:	200c      	movs	r0, #12
  29b07c:	2301      	movs	r3, #1
  29b07e:	f7e6 fa4f 	bl	281520 <_Z11CustomAllocjPKcii>
  29b082:	1c04      	adds	r4, r0, #0
  29b084:	f000 fe8e 	bl	29bda4 <_ZN8GSSplashC1Ev>
  29b088:	1c28      	adds	r0, r5, #0
  29b08a:	1c21      	adds	r1, r4, #0
  29b08c:	f7f3 fa28 	bl	28e4e0 <_ZN12StateMachine12_switchStateEP9StateBase>
  29b090:	1c20      	adds	r0, r4, #0
  29b092:	bd70      	pop	{r4, r5, r6, pc}
  29b094:	003d8b10 	.word	0x003d8b10
  29b098:	fff43b54 	.word	0xfff43b54
