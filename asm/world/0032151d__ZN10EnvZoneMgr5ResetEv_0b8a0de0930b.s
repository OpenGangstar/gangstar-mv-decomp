/* _ZN10EnvZoneMgr5ResetEv
 * EnvZoneMgr::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71454
 * Address: 0x0032151d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71454
 * Status: analysis listing
 */

0032151c <_ZN10EnvZoneMgr5ResetEv>:
  32151c:	2300      	movs	r3, #0
  32151e:	6043      	str	r3, [r0, #4]
  321520:	6003      	str	r3, [r0, #0]
  321522:	6982      	ldr	r2, [r0, #24]
  321524:	6943      	ldr	r3, [r0, #20]
  321526:	4293      	cmp	r3, r2
  321528:	d000      	beq.n	32152c <_ZN10EnvZoneMgr5ResetEv+0x10>
  32152a:	6183      	str	r3, [r0, #24]
  32152c:	4770      	bx	lr
