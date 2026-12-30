--here is the animation format specification (wip)
return {
    --optional:
    Looped = true, --all of these properties are optional defaults for this animation
    PlaybackSpeed = 2,
    Priority = 1,
    Weight = 1,
    
    --required:
    Keyframes = {
        [0] = { --time of keyframes cannot be below 0.
            RightArm = CFrame.new(0, 0.5, -1) * CFrame.Angles(math.rad(90), 0, 0),
            LeftArm = CFrame.identity,
            LeftLeft = CFrame.identity,
            RightLeg = CFrame.identity
        },
        [0.5] = { --this keyframe is now at TimePosition 0.5 seconds.
            RightArm = CFrame.new(0, 1, 2), --every keyframe must have all of the tracks inside the keyframe
            LeftArm = CFrame.new(1, 2, 3), --this is for runtime optimization, it means I only must do one binary search per AnimationTrack, not 4 Binary Searches plus a bunch of indexing (for this example)
            LeftLeg = CFrame.new(1.6, 1, 2),
            RightLeg = CFrame.new(1, 5, 6)
        }
    } --the TimeLength of the animation is calculated when the animation is loaded, don't write it inside here anywhere
}
