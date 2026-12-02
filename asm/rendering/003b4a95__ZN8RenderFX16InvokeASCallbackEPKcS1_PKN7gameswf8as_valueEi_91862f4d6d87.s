/* _ZN8RenderFX16InvokeASCallbackEPKcS1_PKN7gameswf8as_valueEi
 * RenderFX::InvokeASCallback(char const*, char const*, gameswf::as_value const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48029
 * Address: 0x003b4a95  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48029
 * Status: analysis listing
 */

003b4a94 <_ZN8RenderFX16InvokeASCallbackEPKcS1_PKN7gameswf8as_valueEi>:
  3b4a94:	b570      	push	{r4, r5, r6, lr}
  3b4a96:	b082      	sub	sp, #8
  3b4a98:	1c1d      	adds	r5, r3, #0
  3b4a9a:	1c16      	adds	r6, r2, #0
  3b4a9c:	1c04      	adds	r4, r0, #0
  3b4a9e:	f7fc fee7 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b4aa2:	9b06      	ldr	r3, [sp, #24]
  3b4aa4:	1c01      	adds	r1, r0, #0
  3b4aa6:	1c32      	adds	r2, r6, #0
  3b4aa8:	9300      	str	r3, [sp, #0]
  3b4aaa:	1c20      	adds	r0, r4, #0
  3b4aac:	1c2b      	adds	r3, r5, #0
  3b4aae:	f7fe ff7f 	bl	3b39b0 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi>
  3b4ab2:	b002      	add	sp, #8
  3b4ab4:	bd70      	pop	{r4, r5, r6, pc}
