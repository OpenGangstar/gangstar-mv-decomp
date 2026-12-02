/* _ZN13ScriptCommandIN4Data15ActorFollowPathEED1Ev
 * ScriptCommand<Data::ActorFollowPath>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51663
 * Address: 0x002ed349  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51663
 * Status: analysis listing
 */

002ed348 <_ZN13ScriptCommandIN4Data15ActorFollowPathEED1Ev>:
  2ed348:	b510      	push	{r4, lr}
  2ed34a:	4b09      	ldr	r3, [pc, #36]	(2ed370 <_ZN13ScriptCommandIN4Data15ActorFollowPathEED1Ev+0x28>)
  2ed34c:	4a09      	ldr	r2, [pc, #36]	(2ed374 <_ZN13ScriptCommandIN4Data15ActorFollowPathEED1Ev+0x2c>)
  2ed34e:	1c04      	adds	r4, r0, #0
  2ed350:	447b      	add	r3, pc
  2ed352:	589a      	ldr	r2, [r3, r2]
  2ed354:	3208      	adds	r2, #8
  2ed356:	6002      	str	r2, [r0, #0]
  2ed358:	4a07      	ldr	r2, [pc, #28]	(2ed378 <_ZN13ScriptCommandIN4Data15ActorFollowPathEED1Ev+0x30>)
  2ed35a:	589a      	ldr	r2, [r3, r2]
  2ed35c:	3208      	adds	r2, #8
  2ed35e:	6082      	str	r2, [r0, #8]
  2ed360:	6940      	ldr	r0, [r0, #20]
  2ed362:	2800      	cmp	r0, #0
  2ed364:	d001      	beq.n	2ed36a <_ZN13ScriptCommandIN4Data15ActorFollowPathEED1Ev+0x22>
  2ed366:	f794 f857 	bl	281418 <_ZdaPv>
  2ed36a:	1c20      	adds	r0, r4, #0
  2ed36c:	bd10      	pop	{r4, pc}
  2ed36e:	46c0      	nop			(mov r8, r8)
  2ed370:	00386834 	.word	0x00386834
  2ed374:	00002734 	.word	0x00002734
  2ed378:	000024d0 	.word	0x000024d0
