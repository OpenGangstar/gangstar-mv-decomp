/* _ZN10EnvZoneMgr17StopAmbientSoundsEv
 * EnvZoneMgr::StopAmbientSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68655
 * Address: 0x00320f85  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68655
 * Status: analysis listing
 */

00320f84 <_ZN10EnvZoneMgr17StopAmbientSoundsEv>:
  320f84:	b510      	push	{r4, lr}
  320f86:	1c04      	adds	r4, r0, #0
  320f88:	6800      	ldr	r0, [r0, #0]
  320f8a:	2800      	cmp	r0, #0
  320f8c:	d002      	beq.n	320f94 <_ZN10EnvZoneMgr17StopAmbientSoundsEv+0x10>
  320f8e:	2100      	movs	r1, #0
  320f90:	f7ff ffdc 	bl	320f4c <_ZN7EnvZone10DeactivateEi>
  320f94:	6860      	ldr	r0, [r4, #4]
  320f96:	2800      	cmp	r0, #0
  320f98:	d002      	beq.n	320fa0 <_ZN10EnvZoneMgr17StopAmbientSoundsEv+0x1c>
  320f9a:	2100      	movs	r1, #0
  320f9c:	f7ff ffd6 	bl	320f4c <_ZN7EnvZone10DeactivateEi>
  320fa0:	bd10      	pop	{r4, pc}
