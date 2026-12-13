# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
class_name SavedCaptureGenericProfileDataWorkerType
extends GenericProfileDataWorkerType

const jinterfaces_SavedCaptureGenericProfileDataWorkerType = " "
const jclassname_SavedCaptureGenericProfileDataWorkerType = "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType"
var path = null
var lastFrame = 0
static var SAVED_CAPTURE = null
static func jget_SAVED_CAPTURE():
    jclinit_SavedCaptureGenericProfileDataWorkerType()
    return SAVED_CAPTURE
static func jset_SAVED_CAPTURE(value):
    jclinit_SavedCaptureGenericProfileDataWorkerType()
    SAVED_CAPTURE = value
    return value

static var jclinitstate_SavedCaptureGenericProfileDataWorkerType = false
static func jclinit_SavedCaptureGenericProfileDataWorkerType():
    if jclinitstate_SavedCaptureGenericProfileDataWorkerType:
        return
    jclinitstate_SavedCaptureGenericProfileDataWorkerType = true
    SAVED_CAPTURE = SavedCaptureGenericProfileDataWorkerType.new().jinit_SavedCaptureGenericProfileDataWorkerType_3((J.jstrs("Saved ") + J.jstrs(InputImageType.CAPTURE.getName_0())), "c:\\share\\captures\\2\\", 100)

func jfields_SavedCaptureGenericProfileDataWorkerType():
    return self

func jinit_SavedCaptureGenericProfileDataWorkerType_3(name, path, lastFrame):
    jclinit_SavedCaptureGenericProfileDataWorkerType()
    super.jinit_GenericProfileDataWorkerType_1(name)
    self.jfields_SavedCaptureGenericProfileDataWorkerType()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setPath_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setLastFrame_1(lastFrame)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPath_0():
    return self.path

func setPath_1(path):
    self.path = path

func getLastFrame_0():
    return self.lastFrame

func setLastFrame_1(lastFrame):
    self.lastFrame = lastFrame

