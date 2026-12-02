/* _ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb
 * GS3DStuff::loadCityGameObjects(WorldDescriptor const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47654
 * Address: 0x00290049  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47654
 * Status: analysis listing
 */

00290048 <_ZN9GS3DStuff19loadCityGameObjectsERK15WorldDescriptorb>:
  290048:	b570      	push	{r4, r5, r6, lr}
  29004a:	1c05      	adds	r5, r0, #0
  29004c:	1c0c      	adds	r4, r1, #0
  29004e:	f024 fa9d 	bl	2b458c <_ZN5World11GetInstanceEv>
  290052:	1c29      	adds	r1, r5, #0
  290054:	1c22      	adds	r2, r4, #0
  290056:	f024 fa71 	bl	2b453c <_ZN5World17AddFromDescriptorERK15WorldDescriptorb>
  29005a:	bd70      	pop	{r4, r5, r6, pc}
