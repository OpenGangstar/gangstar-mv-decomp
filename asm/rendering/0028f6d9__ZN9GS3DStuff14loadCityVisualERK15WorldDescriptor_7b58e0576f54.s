/* _ZN9GS3DStuff14loadCityVisualERK15WorldDescriptor
 * GS3DStuff::loadCityVisual(WorldDescriptor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49420
 * Address: 0x0028f6d9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49420
 * Status: analysis listing
 */

0028f6d8 <_ZN9GS3DStuff14loadCityVisualERK15WorldDescriptor>:
  28f6d8:	b510      	push	{r4, lr}
  28f6da:	4b03      	ldr	r3, [pc, #12]	(28f6e8 <_ZN9GS3DStuff14loadCityVisualERK15WorldDescriptor+0x10>)
  28f6dc:	4a03      	ldr	r2, [pc, #12]	(28f6ec <_ZN9GS3DStuff14loadCityVisualERK15WorldDescriptor+0x14>)
  28f6de:	447b      	add	r3, pc
  28f6e0:	5899      	ldr	r1, [r3, r2]
  28f6e2:	f7ff fff5 	bl	28f6d0 <_ZN9GS3DStuff12loadCityPartERK15WorldDescriptorRPN6glitch5scene10ISceneNodeE>
  28f6e6:	bd10      	pop	{r4, pc}
  28f6e8:	003e44a6 	.word	0x003e44a6
  28f6ec:	0000219c 	.word	0x0000219c
