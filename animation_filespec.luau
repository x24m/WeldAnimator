--here is the animation format specification (wip)
return {
    --optional: --all of these properties are optional defaults for this animation
    looped = true, --the convention is that snake_case properties are internal and only to be accessed by methods inside the unfinished AnimationTrack class
    priority = 1,
    weight = 1,
    PlaybackSpeed = 2, --PascalCase properties are allowed to be modified without a method without issue
    
    --required:
    keyframes = {
        [0] = { --time of keyframes cannot be below 0.
            RightArm = CFrame.new(0, 0.5, -1) * CFrame.Angles(math.rad(90), 0, 0),
            LeftArm = CFrame.identity, --the keys here will be used to change the transform of the weld you declare with your WeldsDictionary when constructing an Animator (WeldsDictionary looks like so: {[string] : Weld})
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
