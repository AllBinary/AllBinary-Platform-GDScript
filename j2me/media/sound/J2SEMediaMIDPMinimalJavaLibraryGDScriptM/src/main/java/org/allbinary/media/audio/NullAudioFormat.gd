# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name NullAudioFormat
extends JObject

const jinterfaces_NullAudioFormat = " "
const jclassname_NullAudioFormat = "org.allbinary.media.audio.NullAudioFormat"
static var NULL_AUDIO_FORMAT = null
static func jget_NULL_AUDIO_FORMAT():
    jclinit_NullAudioFormat()
    return NULL_AUDIO_FORMAT
static func jset_NULL_AUDIO_FORMAT(value):
    jclinit_NullAudioFormat()
    NULL_AUDIO_FORMAT = value
    return value

static var jclinitstate_NullAudioFormat = false
static func jclinit_NullAudioFormat():
    if jclinitstate_NullAudioFormat:
        return
    jclinitstate_NullAudioFormat = true
    NULL_AUDIO_FORMAT = AudioFormat.new().jinit_AudioFormat_7(AudioFormat.Encoding.jget_PCM_UNSIGNED(), 0.0, 0, 0, 0, 0.0, false)

func jfields_NullAudioFormat():
    return self

func jinit_NullAudioFormat_0():
    jclinit_NullAudioFormat()
    super.jinit_JObject_0()
    self.jfields_NullAudioFormat()
    return self

