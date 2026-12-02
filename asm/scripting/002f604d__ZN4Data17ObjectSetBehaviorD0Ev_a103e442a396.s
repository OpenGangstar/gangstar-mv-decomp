/* _ZN4Data17ObjectSetBehaviorD0Ev
 * Data::ObjectSetBehavior::~ObjectSetBehavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49770
 * Address: 0x002f604d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetBehavior
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49770
 * Status: analysis listing
 */

002f604c <_ZN4Data17ObjectSetBehaviorD0Ev>:
  2f604c:	b510      	push	{r4, lr}
  2f604e:	4b08      	ldr	r3, [pc, #32]	(2f6070 <_ZN4Data17ObjectSetBehaviorD0Ev+0x24>)
  2f6050:	4a08      	ldr	r2, [pc, #32]	(2f6074 <_ZN4Data17ObjectSetBehaviorD0Ev+0x28>)
  2f6052:	1c04      	adds	r4, r0, #0
  2f6054:	447b      	add	r3, pc
  2f6056:	589a      	ldr	r2, [r3, r2]
  2f6058:	3208      	adds	r2, #8
  2f605a:	6002      	str	r2, [r0, #0]
  2f605c:	6900      	ldr	r0, [r0, #16]
  2f605e:	2800      	cmp	r0, #0
  2f6060:	d001      	beq.n	2f6066 <_ZN4Data17ObjectSetBehaviorD0Ev+0x1a>
  2f6062:	f78b f9d9 	bl	281418 <_ZdaPv>
  2f6066:	1c20      	adds	r0, r4, #0
  2f6068:	f78b f9dc 	bl	281424 <_ZdlPv>
  2f606c:	1c20      	adds	r0, r4, #0
  2f606e:	bd10      	pop	{r4, pc}
  2f6070:	0037db30 	.word	0x0037db30
  2f6074:	00001a2c 	.word	0x00001a2c
