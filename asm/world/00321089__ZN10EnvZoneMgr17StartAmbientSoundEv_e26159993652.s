/* _ZN10EnvZoneMgr17StartAmbientSoundEv
 * EnvZoneMgr::StartAmbientSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52116
 * Address: 0x00321089  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52116
 * Status: analysis listing
 */

00321088 <_ZN10EnvZoneMgr17StartAmbientSoundEv>:
  321088:	b510      	push	{r4, lr}
  32108a:	6840      	ldr	r0, [r0, #4]
  32108c:	2800      	cmp	r0, #0
  32108e:	d004      	beq.n	32109a <_ZN10EnvZoneMgr17StartAmbientSoundEv+0x12>
  321090:	21fa      	movs	r1, #250
  321092:	0109      	lsls	r1, r1, #4
  321094:	2200      	movs	r2, #0
  321096:	f7ff ff85 	bl	320fa4 <_ZN7EnvZone8ActivateEib>
  32109a:	bd10      	pop	{r4, pc}
