/* _ZN4Data9ActorStopD0Ev
 * Data::ActorStop::~ActorStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49133
 * Address: 0x002f5c85  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49133
 * Status: analysis listing
 */

002f5c84 <_ZN4Data9ActorStopD0Ev>:
  2f5c84:	b510      	push	{r4, lr}
  2f5c86:	4b08      	ldr	r3, [pc, #32]	(2f5ca8 <_ZN4Data9ActorStopD0Ev+0x24>)
  2f5c88:	4a08      	ldr	r2, [pc, #32]	(2f5cac <_ZN4Data9ActorStopD0Ev+0x28>)
  2f5c8a:	1c04      	adds	r4, r0, #0
  2f5c8c:	447b      	add	r3, pc
  2f5c8e:	589a      	ldr	r2, [r3, r2]
  2f5c90:	3208      	adds	r2, #8
  2f5c92:	6002      	str	r2, [r0, #0]
  2f5c94:	68c0      	ldr	r0, [r0, #12]
  2f5c96:	2800      	cmp	r0, #0
  2f5c98:	d001      	beq.n	2f5c9e <_ZN4Data9ActorStopD0Ev+0x1a>
  2f5c9a:	f78b fbbd 	bl	281418 <_ZdaPv>
  2f5c9e:	1c20      	adds	r0, r4, #0
  2f5ca0:	f78b fbc0 	bl	281424 <_ZdlPv>
  2f5ca4:	1c20      	adds	r0, r4, #0
  2f5ca6:	bd10      	pop	{r4, pc}
  2f5ca8:	0037def8 	.word	0x0037def8
  2f5cac:	000021c4 	.word	0x000021c4
