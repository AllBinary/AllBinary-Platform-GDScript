# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
class_name NoMotionEventProcessor
extends MotionEventProcessor

const jinterfaces_NoMotionEventProcessor = " "
const jclassname_NoMotionEventProcessor = "org.allbinary.android.input.motion.NoMotionEventProcessor"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_NoMotionEventProcessor()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_NoMotionEventProcessor()
    SINGLETON = value
    return value

static var jclinitstate_NoMotionEventProcessor = false
static func jclinit_NoMotionEventProcessor():
    if jclinitstate_NoMotionEventProcessor:
        return
    jclinitstate_NoMotionEventProcessor = true
    SINGLETON = MotionEventProcessor.new().jinit_MotionEventProcessor_0()

func jfields_NoMotionEventProcessor():
    return self

func jinit_NoMotionEventProcessor_0():
    jclinit_NoMotionEventProcessor()
    super.jinit_MotionEventProcessor_0()
    self.jfields_NoMotionEventProcessor()
    return self

static func getInstance_0():
    jclinit_NoMotionEventProcessor()
    return NoMotionEventProcessor.SINGLETON

