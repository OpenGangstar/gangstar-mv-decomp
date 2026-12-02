/* _ZN5Menus15ServiceMissionsD0Ev
 * Menus::ServiceMissions::~ServiceMissions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57374
 * Address: 0x0035c971  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57374
 * Status: analysis listing
 */

0035c970 <_ZN5Menus15ServiceMissionsD0Ev>:
  35c970:	b510      	push	{r4, lr}
  35c972:	4b07      	ldr	r3, [pc, #28]	(35c990 <_ZN5Menus15ServiceMissionsD0Ev+0x20>)
  35c974:	4a07      	ldr	r2, [pc, #28]	(35c994 <_ZN5Menus15ServiceMissionsD0Ev+0x24>)
  35c976:	1c04      	adds	r4, r0, #0
  35c978:	447b      	add	r3, pc
  35c97a:	589a      	ldr	r2, [r3, r2]
  35c97c:	3208      	adds	r2, #8
  35c97e:	6002      	str	r2, [r0, #0]
  35c980:	f7ff fc06 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c984:	1c20      	adds	r0, r4, #0
  35c986:	f724 fd4d 	bl	281424 <_ZdlPv>
  35c98a:	1c20      	adds	r0, r4, #0
  35c98c:	bd10      	pop	{r4, pc}
  35c98e:	46c0      	nop			(mov r8, r8)
  35c990:	0031720c 	.word	0x0031720c
  35c994:	000032c4 	.word	0x000032c4
