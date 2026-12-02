/* _ZN21CustomSkyBoxSceneNode19onRegisterSceneNodeEv
 * CustomSkyBoxSceneNode::onRegisterSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63116
 * Address: 0x002dd005  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63116
 * Status: analysis listing
 */

002dd004 <_ZN21CustomSkyBoxSceneNode19onRegisterSceneNodeEv>:
  2dd004:	b530      	push	{r4, r5, lr}
  2dd006:	2388      	movs	r3, #136
  2dd008:	005b      	lsls	r3, r3, #1
  2dd00a:	1c01      	adds	r1, r0, #0
  2dd00c:	58c0      	ldr	r0, [r0, r3]
  2dd00e:	b087      	sub	sp, #28
  2dd010:	ac05      	add	r4, sp, #20
  2dd012:	6803      	ldr	r3, [r0, #0]
  2dd014:	2203      	movs	r2, #3
  2dd016:	6a5d      	ldr	r5, [r3, #36]
  2dd018:	2300      	movs	r3, #0
  2dd01a:	9305      	str	r3, [sp, #20]
  2dd01c:	9301      	str	r3, [sp, #4]
  2dd01e:	4b06      	ldr	r3, [pc, #24]	(2dd038 <_ZN21CustomSkyBoxSceneNode19onRegisterSceneNodeEv+0x34>)
  2dd020:	9200      	str	r2, [sp, #0]
  2dd022:	1c22      	adds	r2, r4, #0
  2dd024:	9302      	str	r3, [sp, #8]
  2dd026:	2300      	movs	r3, #0
  2dd028:	47a8      	blx	r5
  2dd02a:	1c20      	adds	r0, r4, #0
  2dd02c:	f7a6 fdca 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dd030:	b007      	add	sp, #28
  2dd032:	2001      	movs	r0, #1
  2dd034:	bd30      	pop	{r4, r5, pc}
  2dd036:	46c0      	nop			(mov r8, r8)
  2dd038:	7fffffff 	.word	0x7fffffff
