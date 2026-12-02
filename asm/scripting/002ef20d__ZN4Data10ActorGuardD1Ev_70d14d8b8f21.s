/* _ZN4Data10ActorGuardD1Ev
 * Data::ActorGuard::~ActorGuard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52190
 * Address: 0x002ef20d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGuard
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52190
 * Status: analysis listing
 */

002ef20c <_ZN4Data10ActorGuardD1Ev>:
  2ef20c:	b510      	push	{r4, lr}
  2ef20e:	4b07      	ldr	r3, [pc, #28]	(2ef22c <_ZN4Data10ActorGuardD1Ev+0x20>)
  2ef210:	4a07      	ldr	r2, [pc, #28]	(2ef230 <_ZN4Data10ActorGuardD1Ev+0x24>)
  2ef212:	1c04      	adds	r4, r0, #0
  2ef214:	447b      	add	r3, pc
  2ef216:	589a      	ldr	r2, [r3, r2]
  2ef218:	3208      	adds	r2, #8
  2ef21a:	6002      	str	r2, [r0, #0]
  2ef21c:	68c0      	ldr	r0, [r0, #12]
  2ef21e:	2800      	cmp	r0, #0
  2ef220:	d001      	beq.n	2ef226 <_ZN4Data10ActorGuardD1Ev+0x1a>
  2ef222:	f792 f8f9 	bl	281418 <_ZdaPv>
  2ef226:	1c20      	adds	r0, r4, #0
  2ef228:	bd10      	pop	{r4, pc}
  2ef22a:	46c0      	nop			(mov r8, r8)
  2ef22c:	00384970 	.word	0x00384970
  2ef230:	00003538 	.word	0x00003538
