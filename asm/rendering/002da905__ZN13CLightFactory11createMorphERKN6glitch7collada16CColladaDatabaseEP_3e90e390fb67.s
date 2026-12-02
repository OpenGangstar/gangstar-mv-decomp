/* _ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE
 * CLightFactory::createMorph(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SController*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50214
 * Address: 0x002da905  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50214
 * Status: analysis listing
 */

002da904 <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE>:
  2da904:	b5f0      	push	{r4, r5, r6, r7, lr}
  2da906:	490f      	ldr	r1, [pc, #60]	(2da944 <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE+0x40>)
  2da908:	1c1f      	adds	r7, r3, #0
  2da90a:	4b0f      	ldr	r3, [pc, #60]	(2da948 <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE+0x44>)
  2da90c:	4479      	add	r1, pc
  2da90e:	1c16      	adds	r6, r2, #0
  2da910:	2280      	movs	r2, #128
  2da912:	b083      	sub	sp, #12
  2da914:	1c05      	adds	r5, r0, #0
  2da916:	0052      	lsls	r2, r2, #1
  2da918:	2044      	movs	r0, #68
  2da91a:	18c9      	adds	r1, r1, r3
  2da91c:	2301      	movs	r3, #1
  2da91e:	f7a6 fdff 	bl	281520 <_Z11CustomAllocjPKcii>
  2da922:	9b09      	ldr	r3, [sp, #36]
  2da924:	1c04      	adds	r4, r0, #0
  2da926:	1c31      	adds	r1, r6, #0
  2da928:	9300      	str	r3, [sp, #0]
  2da92a:	1c3a      	adds	r2, r7, #0
  2da92c:	9b08      	ldr	r3, [sp, #32]
  2da92e:	f7ff fd8f 	bl	2da450 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE>
  2da932:	602c      	str	r4, [r5, #0]
  2da934:	2c00      	cmp	r4, #0
  2da936:	d002      	beq.n	2da93e <_ZN13CLightFactory11createMorphERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_11SControllerEPNS1_14CRootSceneNodeE+0x3a>
  2da938:	6863      	ldr	r3, [r4, #4]
  2da93a:	3301      	adds	r3, #1
  2da93c:	6063      	str	r3, [r4, #4]
  2da93e:	b003      	add	sp, #12
  2da940:	1c28      	adds	r0, r5, #0
  2da942:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2da944:	00399278 	.word	0x00399278
  2da948:	fff477a0 	.word	0xfff477a0
