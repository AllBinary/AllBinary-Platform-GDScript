# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name GenericInputAutomationWorker
extends AbstractInputAutomationWorker

const jinterfaces_GenericInputAutomationWorker = " "
const jclassname_GenericInputAutomationWorker = "org.allbinary.input.automation.module.generic.GenericInputAutomationWorker"
var logUtil = null
var PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults"
var lastFrame = null
var frame = null
var genericProfile = null

func jfields_GenericInputAutomationWorker():
    self.logUtil = LogUtil.getInstance_0()
    self.lastFrame = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    return self

func jinit_GenericInputAutomationWorker_4(inputAutomationActionInterface, genericProfile, motionRectangleConstraintsInterface, imageComparatorConstraintsInterface):
    super.jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface)
    self.jfields_GenericInputAutomationWorker()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCaptureWorker_1(GenericProfileCaptureWorkerFactory.getInstance_1(genericProfile))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setInputAutomationActionInterface_1(inputAutomationActionInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setImageComparisonWorker_1(ImageComparisonWorker.new().jinit_ImageComparisonWorker_1(imageComparatorConstraintsInterface))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMotionRectanglesWorker_1(MotionRectanglesWorker.new().jinit_MotionRectanglesWorker_1(motionRectangleConstraintsInterface))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setGenericProfile_1(genericProfile)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var vector = getGenericProfile_0().getGenericProfileDataWorkerTypeVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            var genericProfileDataWorkerType = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.logUtil.putF_3((J.jstrs("Adding Listener: ") + J.jstr(genericProfileDataWorkerType)), self, self.commonStrings.CONSTRUCTOR)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON):
                getCaptureWorker_0().addListenerInterface_1(getImageComparisonWorker_0())
                if JThrowable.any_pending and JThrowable.pending != null: return self
            elif J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION):
                getImageComparisonWorker_0().addListenerInterface_1(getMotionRectanglesWorker_0())
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processDataWorkerResults_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.PROCESS_DATA_WORKER_RESULTS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    waitForDataWorkers_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cacheInterface = CapturedBufferedImagesCacheSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var keyArray = cacheInterface.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (J.jlen(keyArray) > 0):
        self.logUtil.putF_3("Image Available", self, self.PROCESS_DATA_WORKER_RESULTS)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setFrame_1(keyArray[(((int(J.jlen(keyArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (getFrame_0() > self.lastFrame):
            self.logUtil.putF_3((J.jstrs("Processing new frame: ") + J.jstr(getFrame_0())), self, self.PROCESS_DATA_WORKER_RESULTS)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var hashMap = getGenericProfile_0().getGenericProfileActions_0().getHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var set = hashMap.keySet_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs((J.jstrs("Processing ") + J.jstr(set.size_0()))) + J.jstrs("Actions")), self, self.PROCESS_DATA_WORKER_RESULTS)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var actionNameArray = set.toArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var size = J.jlen(actionNameArray)
            if true:
                var index = 0
                while (index < size):
                    var actionNameString = actionNameArray[index]
                    self.logUtil.putF_3((J.jstrs("Processing Action: ") + J.jstrs(actionNameString)), self, self.PROCESS_DATA_WORKER_RESULTS)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var genericProfileAction = hashMap.get_1(actionNameString)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var genericProfileActionScript = genericProfileAction.getGenericProfileActionScript_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var vector = genericProfileActionScript.getProfileActionConditionInterfaceVector_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    CaptureWorkerUtil.processProfileActionConditions_2(vector, getFrame_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.lastFrame = getFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3("Image Not Available", self, self.PROCESS_DATA_WORKER_RESULTS)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    startDataWorkers_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    processDataWorkerResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGenericProfile_0():
    return self.genericProfile

func setGenericProfile_1(genericProfile):
    self.genericProfile = genericProfile

func getFrame_0():
    return self.frame

func setFrame_1(frame):
    self.frame = frame

