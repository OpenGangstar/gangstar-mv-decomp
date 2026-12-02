/* _ZN4Data26ActorWaitCurrentAnimAndSetD1Ev
 * Data::ActorWaitCurrentAnimAndSet::~ActorWaitCurrentAnimAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69301
 * Address: 0x002edd15  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitCurrentAnimAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69301
 * Status: analysis listing
 */

002edd14 <_ZN4Data26ActorWaitCurrentAnimAndSetD1Ev>:
  2edd14:	b510      	push	{r4, lr}
  2edd16:	4b07      	ldr	r3, [pc, #28]	(2edd34 <_ZN4Data26ActorWaitCurrentAnimAndSetD1Ev+0x20>)
  2edd18:	4a07      	ldr	r2, [pc, #28]	(2edd38 <_ZN4Data26ActorWaitCurrentAnimAndSetD1Ev+0x24>)
  2edd1a:	1c04      	adds	r4, r0, #0
  2edd1c:	447b      	add	r3, pc
  2edd1e:	589a      	ldr	r2, [r3, r2]
  2edd20:	3208      	adds	r2, #8
  2edd22:	6002      	str	r2, [r0, #0]
  2edd24:	6940      	ldr	r0, [r0, #20]
  2edd26:	2800      	cmp	r0, #0
  2edd28:	d001      	beq.n	2edd2e <_ZN4Data26ActorWaitCurrentAnimAndSetD1Ev+0x1a>
  2edd2a:	f793 fb75 	bl	281418 <_ZdaPv>
  2edd2e:	1c20      	adds	r0, r4, #0
  2edd30:	bd10      	pop	{r4, pc}
  2edd32:	46c0      	nop			(mov r8, r8)
  2edd34:	00385e68 	.word	0x00385e68
  2edd38:	000016a8 	.word	0x000016a8
