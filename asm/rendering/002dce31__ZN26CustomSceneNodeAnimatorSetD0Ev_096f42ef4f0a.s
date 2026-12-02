/* _ZN26CustomSceneNodeAnimatorSetD0Ev
 * CustomSceneNodeAnimatorSet::~CustomSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69168
 * Address: 0x002dce31  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69168
 * Status: analysis listing
 */

002dce30 <_ZN26CustomSceneNodeAnimatorSetD0Ev>:
  2dce30:	b570      	push	{r4, r5, r6, lr}
  2dce32:	4d0f      	ldr	r5, [pc, #60]	(2dce70 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x40>)
  2dce34:	4b0f      	ldr	r3, [pc, #60]	(2dce74 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x44>)
  2dce36:	4910      	ldr	r1, [pc, #64]	(2dce78 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x48>)
  2dce38:	447d      	add	r5, pc
  2dce3a:	58eb      	ldr	r3, [r5, r3]
  2dce3c:	5869      	ldr	r1, [r5, r1]
  2dce3e:	1c04      	adds	r4, r0, #0
  2dce40:	1c1a      	adds	r2, r3, #0
  2dce42:	33a4      	adds	r3, #164
  2dce44:	6043      	str	r3, [r0, #4]
  2dce46:	4b0d      	ldr	r3, [pc, #52]	(2dce7c <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x4c>)
  2dce48:	320c      	adds	r2, #12
  2dce4a:	6002      	str	r2, [r0, #0]
  2dce4c:	58eb      	ldr	r3, [r5, r3]
  2dce4e:	32c4      	adds	r2, #196
  2dce50:	6682      	str	r2, [r0, #104]
  2dce52:	3308      	adds	r3, #8
  2dce54:	3104      	adds	r1, #4
  2dce56:	6583      	str	r3, [r0, #88]
  2dce58:	f1bc fae6 	bl	499428 <_ZN6glitch7collada21CSceneNodeAnimatorSetD2Ev>
  2dce5c:	4b08      	ldr	r3, [pc, #32]	(2dce80 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x50>)
  2dce5e:	1c20      	adds	r0, r4, #0
  2dce60:	58eb      	ldr	r3, [r5, r3]
  2dce62:	3308      	adds	r3, #8
  2dce64:	66a3      	str	r3, [r4, #104]
  2dce66:	f7a4 fadd 	bl	281424 <_ZdlPv>
  2dce6a:	1c20      	adds	r0, r4, #0
  2dce6c:	bd70      	pop	{r4, r5, r6, pc}
  2dce6e:	46c0      	nop			(mov r8, r8)
  2dce70:	00396d4c 	.word	0x00396d4c
  2dce74:	00002814 	.word	0x00002814
  2dce78:	00002990 	.word	0x00002990
  2dce7c:	00002b78 	.word	0x00002b78
  2dce80:	00001f2c 	.word	0x00001f2c
