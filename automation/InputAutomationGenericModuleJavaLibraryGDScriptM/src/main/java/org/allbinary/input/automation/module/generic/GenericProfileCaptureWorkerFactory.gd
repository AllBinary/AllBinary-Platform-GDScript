# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name GenericProfileCaptureWorkerFactory
extends JObject

const jinterfaces_GenericProfileCaptureWorkerFactory = " "
const jclassname_GenericProfileCaptureWorkerFactory = "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory"

func jfields_GenericProfileCaptureWorkerFactory():
    return self

func jinit_GenericProfileCaptureWorkerFactory_0():
    super.jinit_JObject_0()
    self.jfields_GenericProfileCaptureWorkerFactory()
    pass
    return self

static func getInstance_1(genericProfile):
    var vector = genericProfile.getGenericProfileDataWorkerTypeVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var genericProfileDataWorkerType = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE):
                return ScreenCaptureImagesWorker.new().jinit_ScreenCaptureImagesWorker_0()
            elif J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE):
                return SavedCaptureImagesWorker.new().jinit_SavedCaptureImagesWorker_1(genericProfileDataWorkerType)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1("No CaptureWorkerInterface specified in GenericProfile"))
    return J.jnil()

