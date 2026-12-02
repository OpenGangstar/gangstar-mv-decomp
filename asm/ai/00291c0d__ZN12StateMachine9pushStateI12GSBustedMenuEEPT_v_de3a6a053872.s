/* _ZN12StateMachine9pushStateI12GSBustedMenuEEPT_v
 * GSBustedMenu* StateMachine::pushState<GSBustedMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58819
 * Address: 0x00291c0d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58819
 * Status: analysis listing
 */

00291c0c <_ZN12StateMachine9pushStateI12GSBustedMenuEEPT_v>:
  291c0c:	b570      	push	{r4, r5, r6, lr}
  291c0e:	4b09      	ldr	r3, [pc, #36]	(291c34 <_ZN12StateMachine9pushStateI12GSBustedMenuEEPT_v+0x28>)
  291c10:	4909      	ldr	r1, [pc, #36]	(291c38 <_ZN12StateMachine9pushStateI12GSBustedMenuEEPT_v+0x2c>)
  291c12:	1c05      	adds	r5, r0, #0
  291c14:	447b      	add	r3, pc
  291c16:	1859      	adds	r1, r3, r1
  291c18:	225d      	movs	r2, #93
  291c1a:	200c      	movs	r0, #12
  291c1c:	2301      	movs	r3, #1
  291c1e:	f7ef fc7f 	bl	281520 <_Z11CustomAllocjPKcii>
  291c22:	1c04      	adds	r4, r0, #0
  291c24:	f007 f9ea 	bl	298ffc <_ZN12GSBustedMenuC1Ev>
  291c28:	1c28      	adds	r0, r5, #0
  291c2a:	1c21      	adds	r1, r4, #0
  291c2c:	f7fc fc10 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  291c30:	1c20      	adds	r0, r4, #0
  291c32:	bd70      	pop	{r4, r5, r6, pc}
  291c34:	003e1f70 	.word	0x003e1f70
  291c38:	fff43b54 	.word	0xfff43b54
