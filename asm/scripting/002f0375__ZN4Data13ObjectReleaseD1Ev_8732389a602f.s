/* _ZN4Data13ObjectReleaseD1Ev
 * Data::ObjectRelease::~ObjectRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65605
 * Address: 0x002f0375  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectRelease
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65605
 * Status: analysis listing
 */

002f0374 <_ZN4Data13ObjectReleaseD1Ev>:
  2f0374:	b510      	push	{r4, lr}
  2f0376:	4b07      	ldr	r3, [pc, #28]	(2f0394 <_ZN4Data13ObjectReleaseD1Ev+0x20>)
  2f0378:	4a07      	ldr	r2, [pc, #28]	(2f0398 <_ZN4Data13ObjectReleaseD1Ev+0x24>)
  2f037a:	1c04      	adds	r4, r0, #0
  2f037c:	447b      	add	r3, pc
  2f037e:	589a      	ldr	r2, [r3, r2]
  2f0380:	3208      	adds	r2, #8
  2f0382:	6002      	str	r2, [r0, #0]
  2f0384:	68c0      	ldr	r0, [r0, #12]
  2f0386:	2800      	cmp	r0, #0
  2f0388:	d001      	beq.n	2f038e <_ZN4Data13ObjectReleaseD1Ev+0x1a>
  2f038a:	f791 f845 	bl	281418 <_ZdaPv>
  2f038e:	1c20      	adds	r0, r4, #0
  2f0390:	bd10      	pop	{r4, pc}
  2f0392:	46c0      	nop			(mov r8, r8)
  2f0394:	00383808 	.word	0x00383808
  2f0398:	00002664 	.word	0x00002664
