/* _ZN4Data15StoryWaitBeatenD2Ev
 * Data::StoryWaitBeaten::~StoryWaitBeaten()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50578
 * Address: 0x002f1015  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitBeaten
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50578
 * Status: analysis listing
 */

002f1014 <_ZN4Data15StoryWaitBeatenD2Ev>:
  2f1014:	b510      	push	{r4, lr}
  2f1016:	4b11      	ldr	r3, [pc, #68]	(2f105c <_ZN4Data15StoryWaitBeatenD2Ev+0x48>)
  2f1018:	4a11      	ldr	r2, [pc, #68]	(2f1060 <_ZN4Data15StoryWaitBeatenD2Ev+0x4c>)
  2f101a:	1c04      	adds	r4, r0, #0
  2f101c:	447b      	add	r3, pc
  2f101e:	589a      	ldr	r2, [r3, r2]
  2f1020:	3208      	adds	r2, #8
  2f1022:	6002      	str	r2, [r0, #0]
  2f1024:	68c0      	ldr	r0, [r0, #12]
  2f1026:	2800      	cmp	r0, #0
  2f1028:	d001      	beq.n	2f102e <_ZN4Data15StoryWaitBeatenD2Ev+0x1a>
  2f102a:	f790 f9f5 	bl	281418 <_ZdaPv>
  2f102e:	6960      	ldr	r0, [r4, #20]
  2f1030:	2800      	cmp	r0, #0
  2f1032:	d001      	beq.n	2f1038 <_ZN4Data15StoryWaitBeatenD2Ev+0x24>
  2f1034:	f790 f9f0 	bl	281418 <_ZdaPv>
  2f1038:	69e0      	ldr	r0, [r4, #28]
  2f103a:	2800      	cmp	r0, #0
  2f103c:	d001      	beq.n	2f1042 <_ZN4Data15StoryWaitBeatenD2Ev+0x2e>
  2f103e:	f790 f9eb 	bl	281418 <_ZdaPv>
  2f1042:	6a60      	ldr	r0, [r4, #36]
  2f1044:	2800      	cmp	r0, #0
  2f1046:	d001      	beq.n	2f104c <_ZN4Data15StoryWaitBeatenD2Ev+0x38>
  2f1048:	f790 f9e6 	bl	281418 <_ZdaPv>
  2f104c:	6ae0      	ldr	r0, [r4, #44]
  2f104e:	2800      	cmp	r0, #0
  2f1050:	d001      	beq.n	2f1056 <_ZN4Data15StoryWaitBeatenD2Ev+0x42>
  2f1052:	f790 f9e1 	bl	281418 <_ZdaPv>
  2f1056:	1c20      	adds	r0, r4, #0
  2f1058:	bd10      	pop	{r4, pc}
  2f105a:	46c0      	nop			(mov r8, r8)
  2f105c:	00382b68 	.word	0x00382b68
  2f1060:	00003228 	.word	0x00003228
