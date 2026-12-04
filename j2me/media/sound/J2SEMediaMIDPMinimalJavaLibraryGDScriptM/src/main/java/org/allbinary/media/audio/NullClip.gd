# Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name NullClip
extends JObject

const jinterfaces_NullClip = " Clip "
const jclassname_NullClip = "org.allbinary.media.audio.NullClip"
static var NULL_CONTROL = null
static func jget_NULL_CONTROL():
    jclinit_NullClip()
    return NULL_CONTROL
static func jset_NULL_CONTROL(value):
    jclinit_NullClip()
    NULL_CONTROL = value
    return value

static var jclinitstate_NullClip = false
static func jclinit_NullClip():
    if jclinitstate_NullClip:
        return
    jclinitstate_NullClip = true
    NULL_CONTROL = NullJ2SEControl.new().jinit_NullJ2SEControl_1(BooleanControl.Type.MUTE)

func jfields_NullClip():
    return self

func jinit_NullClip_0():
    jclinit_NullClip()
    super.jinit_JObject_0()
    self.jfields_NullClip()
    return self

func open_4(format, data, offset, bufferSize):
    pass

func open_1(stream):
    pass

func getFrameLength_0():
    return 0

func getMicrosecondLength_0():
    return 0

func setFramePosition_1(frames):
    pass

func setMicrosecondPosition_1(microseconds):
    pass

func setLoopPoints_2(start, end):
    pass

func loop_1(count):
    pass

func drain_0():
    pass

func flush_0():
    pass

func start_0():
    pass

func stop_0():
    pass

func isRunning_0():
    return false

func isActive_0():
    return false

func getFormat_0():
    return NullAudioFormat.jget_NULL_AUDIO_FORMAT()

func getBufferSize_0():
    return 0

func available_0():
    return 0

func getFramePosition_0():
    return 0

func getLongFramePosition_0():
    return 0

func getMicrosecondPosition_0():
    return 0

func getLevel_0():
    return 0.0

func getLineInfo_0():
    return DataLine.Info.new().jinit_Info_2(getClass_0(), NullAudioFormat.jget_NULL_AUDIO_FORMAT())

func open_0():
    pass

func close_0():
    pass

func isOpen_0():
    return false

func getControls_0():
    return J.jnewarray(0, null)

func isControlSupported_1(control):
    return false

func getControl_1(control):
    return NullClip.NULL_CONTROL

func addLineListener_1(listener):
    pass

func removeLineListener_1(listener):
    pass

