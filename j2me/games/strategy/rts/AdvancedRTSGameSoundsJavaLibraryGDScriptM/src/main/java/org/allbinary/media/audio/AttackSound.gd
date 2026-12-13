# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name AttackSound
extends CompositeSound

const jinterfaces_AttackSound = " "
const jclassname_AttackSound = "org.allbinary.media.audio.AttackSound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_AttackSound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_AttackSound()
    soundInterface = value
    return value

static var jclinitstate_AttackSound = false
static func jclinit_AttackSound():
    if jclinitstate_AttackSound:
        return
    jclinitstate_AttackSound = true
    soundInterface = AttackSound.new().jinit_AttackSound_0()

func jfields_AttackSound():
    return self

func jinit_AttackSound_0():
    jclinit_AttackSound()
    super.jinit_CompositeSound_1("resource:/wav/attack.wav")
    self.jfields_AttackSound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_AttackSound()
    return AttackSound.soundInterface

