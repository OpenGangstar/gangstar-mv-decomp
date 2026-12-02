/* _ZN4Data9IBehaviorD1Ev
 * Data::IBehavior::~IBehavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64422
 * Address: 0x002c9121  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:IBehavior:Data::IBehavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64422
 * Status: analysis listing
 */

002c9120 <_ZN4Data9IBehaviorD1Ev>:
  2c9120:	b510      	push	{r4, lr}
  2c9122:	4b07      	ldr	r3, [pc, #28]	(2c9140 <_ZN4Data9IBehaviorD1Ev+0x20>)
  2c9124:	4a07      	ldr	r2, [pc, #28]	(2c9144 <_ZN4Data9IBehaviorD1Ev+0x24>)
  2c9126:	1c04      	adds	r4, r0, #0
  2c9128:	447b      	add	r3, pc
  2c912a:	589a      	ldr	r2, [r3, r2]
  2c912c:	3208      	adds	r2, #8
  2c912e:	6002      	str	r2, [r0, #0]
  2c9130:	68c0      	ldr	r0, [r0, #12]
  2c9132:	2800      	cmp	r0, #0
  2c9134:	d001      	beq.n	2c913a <_ZN4Data9IBehaviorD1Ev+0x1a>
  2c9136:	f7b8 f96f 	bl	281418 <_ZdaPv>
  2c913a:	1c20      	adds	r0, r4, #0
  2c913c:	bd10      	pop	{r4, pc}
  2c913e:	46c0      	nop			(mov r8, r8)
  2c9140:	003aaa5c 	.word	0x003aaa5c
  2c9144:	0000191c 	.word	0x0000191c
