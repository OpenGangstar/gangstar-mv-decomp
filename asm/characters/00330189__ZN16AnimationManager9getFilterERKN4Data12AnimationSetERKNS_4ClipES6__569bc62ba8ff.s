/* _ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_
 * AnimationManager::getFilter(Data::AnimationSet const&, AnimationManager::Clip const&, AnimationManager::Clip const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52037
 * Address: 0x00330189  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52037
 * Status: analysis listing
 */

00330188 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_>:
  330188:	b570      	push	{r4, r5, r6, lr}
  33018a:	1c05      	adds	r5, r0, #0
  33018c:	6988      	ldr	r0, [r1, #24]
  33018e:	1c0c      	adds	r4, r1, #0
  330190:	1c16      	adds	r6, r2, #0
  330192:	f7ff fe17 	bl	32fdc4 <_ZN16AnimationManager15isFullAnimationEi>
  330196:	2301      	movs	r3, #1
  330198:	2800      	cmp	r0, #0
  33019a:	d109      	bne.n	3301b0 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x28>
  33019c:	6962      	ldr	r2, [r4, #20]
  33019e:	2a7b      	cmp	r2, #123
  3301a0:	d008      	beq.n	3301b4 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x2c>
  3301a2:	2aa4      	cmp	r2, #164
  3301a4:	d006      	beq.n	3301b4 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x2c>
  3301a6:	2a05      	cmp	r2, #5
  3301a8:	d004      	beq.n	3301b4 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x2c>
  3301aa:	2302      	movs	r3, #2
  3301ac:	2a03      	cmp	r2, #3
  3301ae:	d001      	beq.n	3301b4 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x2c>
  3301b0:	1c18      	adds	r0, r3, #0
  3301b2:	bd70      	pop	{r4, r5, r6, pc}
  3301b4:	f76f f84a 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3301b8:	6972      	ldr	r2, [r6, #20]
  3301ba:	1c29      	adds	r1, r5, #0
  3301bc:	f7ff fe20 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3301c0:	1c04      	adds	r4, r0, #0
  3301c2:	f76f f843 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3301c6:	1c29      	adds	r1, r5, #0
  3301c8:	2250      	movs	r2, #80
  3301ca:	f7ff fe19 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3301ce:	4284      	cmp	r4, r0
  3301d0:	d008      	beq.n	3301e4 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x5c>
  3301d2:	f76f f83b 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3301d6:	1c29      	adds	r1, r5, #0
  3301d8:	224f      	movs	r2, #79
  3301da:	f7ff fe11 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3301de:	2308      	movs	r3, #8
  3301e0:	4284      	cmp	r4, r0
  3301e2:	d1e5      	bne.n	3301b0 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x28>
  3301e4:	2304      	movs	r3, #4
  3301e6:	e7e3      	b.n	3301b0 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_+0x28>
