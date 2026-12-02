/* _ZN4Data9ItemPlaceD1Ev
 * Data::ItemPlace::~ItemPlace()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66577
 * Address: 0x002f0055  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ItemPlace
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66577
 * Status: analysis listing
 */

002f0054 <_ZN4Data9ItemPlaceD1Ev>:
  2f0054:	b510      	push	{r4, lr}
  2f0056:	4b07      	ldr	r3, [pc, #28]	(2f0074 <_ZN4Data9ItemPlaceD1Ev+0x20>)
  2f0058:	4a07      	ldr	r2, [pc, #28]	(2f0078 <_ZN4Data9ItemPlaceD1Ev+0x24>)
  2f005a:	1c04      	adds	r4, r0, #0
  2f005c:	447b      	add	r3, pc
  2f005e:	589a      	ldr	r2, [r3, r2]
  2f0060:	3208      	adds	r2, #8
  2f0062:	6002      	str	r2, [r0, #0]
  2f0064:	6900      	ldr	r0, [r0, #16]
  2f0066:	2800      	cmp	r0, #0
  2f0068:	d001      	beq.n	2f006e <_ZN4Data9ItemPlaceD1Ev+0x1a>
  2f006a:	f791 f9d5 	bl	281418 <_ZdaPv>
  2f006e:	1c20      	adds	r0, r4, #0
  2f0070:	bd10      	pop	{r4, pc}
  2f0072:	46c0      	nop			(mov r8, r8)
  2f0074:	00383b28 	.word	0x00383b28
  2f0078:	00000570 	.word	0x00000570
