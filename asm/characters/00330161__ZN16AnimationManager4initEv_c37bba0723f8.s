/* _ZN16AnimationManager4initEv
 * AnimationManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53264
 * Address: 0x00330161  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53264
 * Status: analysis listing
 */

00330160 <_ZN16AnimationManager4initEv>:
  330160:	b570      	push	{r4, r5, r6, lr}
  330162:	4c06      	ldr	r4, [pc, #24]	(33017c <_ZN16AnimationManager4initEv+0x1c>)
  330164:	4906      	ldr	r1, [pc, #24]	(330180 <_ZN16AnimationManager4initEv+0x20>)
  330166:	1c05      	adds	r5, r0, #0
  330168:	447c      	add	r4, pc
  33016a:	1861      	adds	r1, r4, r1
  33016c:	f7ff ffa6 	bl	3300bc <_ZN16AnimationManager14loadAnimationsEPKc>
  330170:	4904      	ldr	r1, [pc, #16]	(330184 <_ZN16AnimationManager4initEv+0x24>)
  330172:	1c28      	adds	r0, r5, #0
  330174:	1861      	adds	r1, r4, r1
  330176:	f7ff ff4b 	bl	330010 <_ZN16AnimationManager17loadAnimationSetsEPKc>
  33017a:	bd70      	pop	{r4, r5, r6, pc}
  33017c:	00343a1c 	.word	0x00343a1c
  330180:	fff4a960 	.word	0xfff4a960
  330184:	fff4a97c 	.word	0xfff4a97c
