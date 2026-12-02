/* _ZN5Menus17ServiceCorruptionD0Ev
 * Menus::ServiceCorruption::~ServiceCorruption()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68364
 * Address: 0x0035ca11  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68364
 * Status: analysis listing
 */

0035ca10 <_ZN5Menus17ServiceCorruptionD0Ev>:
  35ca10:	b510      	push	{r4, lr}
  35ca12:	4b07      	ldr	r3, [pc, #28]	(35ca30 <_ZN5Menus17ServiceCorruptionD0Ev+0x20>)
  35ca14:	4a07      	ldr	r2, [pc, #28]	(35ca34 <_ZN5Menus17ServiceCorruptionD0Ev+0x24>)
  35ca16:	1c04      	adds	r4, r0, #0
  35ca18:	447b      	add	r3, pc
  35ca1a:	589a      	ldr	r2, [r3, r2]
  35ca1c:	3208      	adds	r2, #8
  35ca1e:	6002      	str	r2, [r0, #0]
  35ca20:	f7ff fbb6 	bl	35c190 <_ZN9MenuStateD2Ev>
  35ca24:	1c20      	adds	r0, r4, #0
  35ca26:	f724 fcfd 	bl	281424 <_ZdlPv>
  35ca2a:	1c20      	adds	r0, r4, #0
  35ca2c:	bd10      	pop	{r4, pc}
  35ca2e:	46c0      	nop			(mov r8, r8)
  35ca30:	0031716c 	.word	0x0031716c
  35ca34:	000032c4 	.word	0x000032c4
