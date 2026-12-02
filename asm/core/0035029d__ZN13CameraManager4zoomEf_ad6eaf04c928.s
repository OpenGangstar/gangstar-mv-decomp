/* _ZN13CameraManager4zoomEf
 * CameraManager::zoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70328
 * Address: 0x0035029d  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70328
 * Status: analysis listing
 */

0035029c <_ZN13CameraManager4zoomEf>:
  35029c:	b510      	push	{r4, lr}
  35029e:	6880      	ldr	r0, [r0, #8]
  3502a0:	2800      	cmp	r0, #0
  3502a2:	d002      	beq.n	3502aa <_ZN13CameraManager4zoomEf+0xe>
  3502a4:	6803      	ldr	r3, [r0, #0]
  3502a6:	6a5b      	ldr	r3, [r3, #36]
  3502a8:	4798      	blx	r3
  3502aa:	bd10      	pop	{r4, pc}
