# OfficeWars — Devin gameplay asset pack v1

A first engine-integration package for the original OfficeWars developer fighter. All models are GLB (glTF 2.0), self-contained, with embedded textures. No external texture files are required.

## Assets

| File | Contents |
|---|---|
| devin_character.glb | 1.72 m Devin; 14,798 triangles; 22 deform joints; 25 baked skeletal animation clips; 8 attachment locators |
| devin_laptop.glb | 0.34 m wide open laptop; 8,000 triangles; emissive screen; summon and impact-recoil rigid clips |
| devin_bug.glb | 0.32 m wide bug; 8,000 triangles; emissive highlights; five rigid-body clips |
| devin_moves.json | Provisional 60 FPS combat timing/attack windows, sockets and approximate hurtboxes |
| asset_validation.json | Structural QA, model statistics, hashes, animation list, height-correction sampling |
| devin_texture_preview.png | Actual model renders from front, three-quarter and back |
| devin_action_preview.png | Nine sampled actual skeletal poses (props and effects not attached in this preview) |

## Import contract

- Meters; +Y up; +Z is model-forward, not necessarily your engine's default forward.
- Character GLB neutral mesh and both props have floor/bottom origins. The character skin root is near the floor. Use the game object root to move along the combat lane. Turn the whole character to face the opponent.
- Animation curves sampled across each clip at approximately 30 samples per second, playable with interpolation. Combat data uses a separate 60 FPS simulation frame convention (frame 0 is the first frame).
- Import character and props as three separate scene/asset instances. Keep imported joint names and socket nodes. No dependency on a specific game engine is assumed.
- Use a state machine: idle, walk_forward, walk_backward loop; other actions play one shot unless your controller intentionally holds a pose. Crouch/block include entrance/exit timing; controller should hold or replay their pose as appropriate. Movement, facing, input, collision, hitstop, damage, transitions and cancel rules are gameplay logic not embedded in GLB.
- Root vertical animation keeps the lowest mesh point near the floor at bake samples; jump/air attacks retain an upward arc. Do not add the same visual jump displacement twice. Couple collision motion to your game controller. No foot-plant IK or actual collision constraints are provided.
- Attach a separate laptop instance to Socket_Laptop during the laptop attacks. The socket is a provisional locator on the left hand, not a finished two-hand grip. Test and adjust its local rotation/offset, visibility and the second-hand pose in-engine.
- Instantiate the bug at Socket_BugSpawn. The spawn transform should be sampled from Devin's current world transform. Move/scuttle the bug using gameplay position; prop animations represent body gestures only.
- Use glow/bloom on the emissive laptop/bug material if desired. Material textures are 1024x1024. Base color is preserved from the texture pass; smooth normals were restored by matching the original optimized mesh exactly. Prop emission is derived from cyan pixels. There are no normal-detail, specular-detail or dedicated roughness maps.

## 25 character clips

**Locomotion and defense:** idle, walk_forward, walk_backward, crouch, jump, block.

**Basic attacks:** light_punch, heavy_punch, light_kick, heavy_kick.

**Reactions:** hit_reaction, knockdown, get_up.

**Original developer-themed attacks:** keyboard_smash, laptop_slam, null_pointer, hotfix_uppercut, force_push, rebase, known_issue, infinite_loop, production_hotfix, production_deployment.

**Personality:** taunt, victory.

## Integration draft — remaining work before release

These assets were generated from user-supplied references and sculpted/optimized with the existing Hunyuan/Modly workflow. The supplied model has triangular decimated geometry rather than manual deformation retopology. The 22-joint rig has no individual fingers, facial joints or morph targets. The grip and facial expressions require further work. The laptop is a welded open mesh, not an articulating hinge; the bug has a welded body and legs (rigid-body clips only). Full hand posing, bug leg articulation, and laptop grip contact require separate modeling or rigging. The current clips are original procedural first passes, not polished fighting-game animations. Explicit attack windows and hit radii are provisional and have not been play-tested. There is no tested engine-specific controller here.

Review the model-generation license before commercial distribution, especially territorial restrictions in the underlying Hunyuan3D model license. Do not assume game distribution rights from technical success alone.

Next: import these assets into your chosen engine; inspect fighting-camera silhouette, transitions, two-handed prop contact, defect areas at elbows/knees, attacks and hitboxes. Then refine on measured gameplay frames.
