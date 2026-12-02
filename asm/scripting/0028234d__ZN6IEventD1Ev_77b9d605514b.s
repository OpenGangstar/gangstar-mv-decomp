/* _ZN6IEventD1Ev
 * IEvent::~IEvent()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69221
 * Address: 0x0028234d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:IEvent; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69221
 * Status: analysis listing
 */

0028234c <_ZN6IEventD1Ev>:
  28234c:	4b03      	ldr	r3, [pc, #12]	(28235c <_ZN6IEventD1Ev+0x10>)
  28234e:	4a04      	ldr	r2, [pc, #16]	(282360 <_ZN6IEventD1Ev+0x14>)
  282350:	447b      	add	r3, pc
  282352:	589a      	ldr	r2, [r3, r2]
  282354:	3208      	adds	r2, #8
  282356:	6002      	str	r2, [r0, #0]
  282358:	4770      	bx	lr
  28235a:	46c0      	nop			(mov r8, r8)
  28235c:	003f1834 	.word	0x003f1834
  282360:	0000092c 	.word	0x0000092c
