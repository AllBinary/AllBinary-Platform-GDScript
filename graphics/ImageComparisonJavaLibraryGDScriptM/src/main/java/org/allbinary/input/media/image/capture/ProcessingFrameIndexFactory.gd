# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name ProcessingFrameIndexFactory
extends JObject

const jinterfaces_ProcessingFrameIndexFactory = " "
const jclassname_ProcessingFrameIndexFactory = "org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory"
static var currentFrame = 0
static func jget_currentFrame():
    return currentFrame
static func jset_currentFrame(value):
    currentFrame = value
    return value

func jfields_ProcessingFrameIndexFactory():
    return self

func jinit_ProcessingFrameIndexFactory_0():
    super.jinit_JObject_0()
    self.jfields_ProcessingFrameIndexFactory()
    pass
    return self

static func next_0():
    var jtemp1 = ProcessingFrameIndexFactory.currentFrame
    ProcessingFrameIndexFactory.currentFrame = ProcessingFrameIndexFactory.currentFrame + 1
    return jtemp1

