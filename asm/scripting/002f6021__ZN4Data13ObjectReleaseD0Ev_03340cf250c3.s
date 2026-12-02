/* _ZN4Data13ObjectReleaseD0Ev
 * Data::ObjectRelease::~ObjectRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60957
 * Address: 0x002f6021  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectRelease
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60957
 * Status: analysis listing
 */

002f6020 <_ZN4Data13ObjectReleaseD0Ev>:
  2f6020:	b510      	push	{r4, lr}
  2f6022:	4b08      	ldr	r3, [pc, #32]	(2f6044 <_ZN4Data13ObjectReleaseD0Ev+0x24>)
  2f6024:	4a08      	ldr	r2, [pc, #32]	(2f6048 <_ZN4Data13ObjectReleaseD0Ev+0x28>)
  2f6026:	1c04      	adds	r4, r0, #0
  2f6028:	447b      	add	r3, pc
  2f602a:	589a      	ldr	r2, [r3, r2]
  2f602c:	3208      	adds	r2, #8
  2f602e:	6002      	str	r2, [r0, #0]
  2f6030:	68c0      	ldr	r0, [r0, #12]
  2f6032:	2800      	cmp	r0, #0
  2f6034:	d001      	beq.n	2f603a <_ZN4Data13ObjectReleaseD0Ev+0x1a>
  2f6036:	f78b f9ef 	bl	281418 <_ZdaPv>
  2f603a:	1c20      	adds	r0, r4, #0
  2f603c:	f78b f9f2 	bl	281424 <_ZdlPv>
  2f6040:	1c20      	adds	r0, r4, #0
  2f6042:	bd10      	pop	{r4, pc}
  2f6044:	0037db5c 	.word	0x0037db5c
  2f6048:	00002664 	.word	0x00002664
