/* _ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE
 * GS3DStuff::drawPoint(glitch::core::vector3d<float>, float, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60759
 * Address: 0x00292929  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60759
 * Status: analysis listing
 */

00292928 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>:
  292928:	b5f0      	push	{r4, r5, r6, r7, lr}
  29292a:	465f      	mov	r7, fp
  29292c:	4656      	mov	r6, sl
  29292e:	464d      	mov	r5, r9
  292930:	4644      	mov	r4, r8
  292932:	b4f0      	push	{r4, r5, r6, r7}
  292934:	b089      	sub	sp, #36
  292936:	9301      	str	r3, [sp, #4]
  292938:	6806      	ldr	r6, [r0, #0]
  29293a:	1c05      	adds	r5, r0, #0
  29293c:	4688      	mov	r8, r1
  29293e:	1c30      	adds	r0, r6, #0
  292940:	1c11      	adds	r1, r2, #0
  292942:	1c14      	adds	r4, r2, #0
  292944:	f7eb efae 	blx	27e8a4 <_stack+0x1fe8a4>
  292948:	686f      	ldr	r7, [r5, #4]
  29294a:	4681      	mov	r9, r0
  29294c:	1c21      	adds	r1, r4, #0
  29294e:	1c38      	adds	r0, r7, #0
  292950:	f7eb efa8 	blx	27e8a4 <_stack+0x1fe8a4>
  292954:	68a9      	ldr	r1, [r5, #8]
  292956:	4683      	mov	fp, r0
  292958:	4640      	mov	r0, r8
  29295a:	f7ec eb40 	blx	27efdc <_stack+0x1fefdc>
  29295e:	1c21      	adds	r1, r4, #0
  292960:	1c05      	adds	r5, r0, #0
  292962:	f7eb efa0 	blx	27e8a4 <_stack+0x1fe8a4>
  292966:	1c21      	adds	r1, r4, #0
  292968:	4682      	mov	sl, r0
  29296a:	1c30      	adds	r0, r6, #0
  29296c:	f7ec eb36 	blx	27efdc <_stack+0x1fefdc>
  292970:	1c39      	adds	r1, r7, #0
  292972:	4680      	mov	r8, r0
  292974:	1c20      	adds	r0, r4, #0
  292976:	f7ec eb32 	blx	27efdc <_stack+0x1fefdc>
  29297a:	1c29      	adds	r1, r5, #0
  29297c:	1c06      	adds	r6, r0, #0
  29297e:	1c20      	adds	r0, r4, #0
  292980:	f7ec eb2c 	blx	27efdc <_stack+0x1fefdc>
  292984:	464b      	mov	r3, r9
  292986:	ac02      	add	r4, sp, #8
  292988:	9302      	str	r3, [sp, #8]
  29298a:	465b      	mov	r3, fp
  29298c:	6063      	str	r3, [r4, #4]
  29298e:	4653      	mov	r3, sl
  292990:	60a3      	str	r3, [r4, #8]
  292992:	4643      	mov	r3, r8
  292994:	60e3      	str	r3, [r4, #12]
  292996:	6126      	str	r6, [r4, #16]
  292998:	6160      	str	r0, [r4, #20]
  29299a:	f7ef fd35 	bl	282408 <_ZN11Application11GetInstanceEv>
  29299e:	9901      	ldr	r1, [sp, #4]
  2929a0:	1c20      	adds	r0, r4, #0
  2929a2:	f7ff ff67 	bl	292874 <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>
  2929a6:	b009      	add	sp, #36
  2929a8:	bc3c      	pop	{r2, r3, r4, r5}
  2929aa:	4690      	mov	r8, r2
  2929ac:	4699      	mov	r9, r3
  2929ae:	46a2      	mov	sl, r4
  2929b0:	46ab      	mov	fp, r5
  2929b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
