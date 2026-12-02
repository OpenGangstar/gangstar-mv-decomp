/* _ZN26CustomSceneNodeAnimatorSetD1Ev
 * CustomSceneNodeAnimatorSet::~CustomSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48257
 * Address: 0x002dc4f1  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48257
 * Status: analysis listing
 */

002dc4f0 <_ZN26CustomSceneNodeAnimatorSetD1Ev>:
  2dc4f0:	b570      	push	{r4, r5, r6, lr}
  2dc4f2:	4d0d      	ldr	r5, [pc, #52]	(2dc528 <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x38>)
  2dc4f4:	4b0d      	ldr	r3, [pc, #52]	(2dc52c <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x3c>)
  2dc4f6:	490e      	ldr	r1, [pc, #56]	(2dc530 <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x40>)
  2dc4f8:	447d      	add	r5, pc
  2dc4fa:	58eb      	ldr	r3, [r5, r3]
  2dc4fc:	5869      	ldr	r1, [r5, r1]
  2dc4fe:	1c04      	adds	r4, r0, #0
  2dc500:	1c1a      	adds	r2, r3, #0
  2dc502:	33a4      	adds	r3, #164
  2dc504:	6043      	str	r3, [r0, #4]
  2dc506:	4b0b      	ldr	r3, [pc, #44]	(2dc534 <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x44>)
  2dc508:	320c      	adds	r2, #12
  2dc50a:	6002      	str	r2, [r0, #0]
  2dc50c:	58eb      	ldr	r3, [r5, r3]
  2dc50e:	32c4      	adds	r2, #196
  2dc510:	6682      	str	r2, [r0, #104]
  2dc512:	3308      	adds	r3, #8
  2dc514:	6583      	str	r3, [r0, #88]
  2dc516:	3104      	adds	r1, #4
  2dc518:	f1bc ff86 	bl	499428 <_ZN6glitch7collada21CSceneNodeAnimatorSetD2Ev>
  2dc51c:	4b06      	ldr	r3, [pc, #24]	(2dc538 <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x48>)
  2dc51e:	1c20      	adds	r0, r4, #0
  2dc520:	58eb      	ldr	r3, [r5, r3]
  2dc522:	3308      	adds	r3, #8
  2dc524:	66a3      	str	r3, [r4, #104]
  2dc526:	bd70      	pop	{r4, r5, r6, pc}
  2dc528:	0039768c 	.word	0x0039768c
  2dc52c:	00002814 	.word	0x00002814
  2dc530:	00002990 	.word	0x00002990
  2dc534:	00002b78 	.word	0x00002b78
  2dc538:	00001f2c 	.word	0x00001f2c
