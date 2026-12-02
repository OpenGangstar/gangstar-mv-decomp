/* _ZN13CLightFactoryD1Ev
 * CLightFactory::~CLightFactory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70283
 * Address: 0x00285801  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70283
 * Status: analysis listing
 */

00285800 <_ZN13CLightFactoryD1Ev>:
  285800:	b510      	push	{r4, lr}
  285802:	4b05      	ldr	r3, [pc, #20]	(285818 <_ZN13CLightFactoryD1Ev+0x18>)
  285804:	4a05      	ldr	r2, [pc, #20]	(28581c <_ZN13CLightFactoryD1Ev+0x1c>)
  285806:	1c04      	adds	r4, r0, #0
  285808:	447b      	add	r3, pc
  28580a:	589a      	ldr	r2, [r3, r2]
  28580c:	3208      	adds	r2, #8
  28580e:	6002      	str	r2, [r0, #0]
  285810:	f1fc fe00 	bl	482414 <_ZN6glitch7collada15CColladaFactoryD2Ev>
  285814:	1c20      	adds	r0, r4, #0
  285816:	bd10      	pop	{r4, pc}
  285818:	003ee37c 	.word	0x003ee37c
  28581c:	00000b40 	.word	0x00000b40
