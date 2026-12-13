# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name WorkSound
extends CompositeSound

const jinterfaces_WorkSound = " "
const jclassname_WorkSound = "org.allbinary.media.audio.WorkSound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_WorkSound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_WorkSound()
    soundInterface = value
    return value

static var jclinitstate_WorkSound = false
static func jclinit_WorkSound():
    if jclinitstate_WorkSound:
        return
    jclinitstate_WorkSound = true
    soundInterface = WorkSound.new().jinit_WorkSound_0()

func jfields_WorkSound():
    return self

func jinit_WorkSound_0():
    jclinit_WorkSound()
    super.jinit_CompositeSound_1("resource:/wav/work.wav")
    self.jfields_WorkSound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_WorkSound()
    return WorkSound.soundInterface

