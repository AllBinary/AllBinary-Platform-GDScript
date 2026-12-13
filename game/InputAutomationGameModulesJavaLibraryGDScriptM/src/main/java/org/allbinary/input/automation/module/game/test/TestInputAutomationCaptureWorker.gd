# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.test
class_name TestInputAutomationCaptureWorker
extends AbstractInputAutomationWorker

const jinterfaces_TestInputAutomationCaptureWorker = " "
const jclassname_TestInputAutomationCaptureWorker = "org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker"
var logUtil = null
var genericProfileActions = null
var MESSAGE = "GenericInputAutomationCaptureWorker"
var PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults"
var IMAGE_AVAILABLE_SO_PROCESSING = "Image Available so processing"
var IMAGE_NOT_AVAILABLE = "Image Not Available"

func jfields_TestInputAutomationCaptureWorker():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TestInputAutomationCaptureWorker_4(inputAutomationActionInterface, genericProfileActions, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface):
    super.jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface)
    self.jfields_TestInputAutomationCaptureWorker()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.MESSAGE, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setGenericProfileActions_1(genericProfileActions)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processDataWorkerResults_0():
    var cacheInterface = CapturedBufferedImagesCacheSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (cacheInterface.keySet_0().size_0() > 0):
        self.logUtil.putF_3(self.IMAGE_AVAILABLE_SO_PROCESSING, self, self.PROCESS_DATA_WORKER_RESULTS)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var anyType = cacheInterface.keySet_0().toArray_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hashMap = getGenericProfileActions_0().getHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var set = hashMap.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var actionNameArray = set.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var size = J.jlen(actionNameArray)
        if true:
            var index = 0
            while (index < size):
                var actionNameString = actionNameArray[index]
                var genericProfileAction = hashMap.get_1(actionNameString)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var genericProfileActionScript = genericProfileAction.getGenericProfileActionScript_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                var vector = genericProfileActionScript.getProfileActionConditionInterfaceVector_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        cacheInterface.get_1(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3(self.IMAGE_NOT_AVAILABLE, self, self.PROCESS_DATA_WORKER_RESULTS)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    startDataWorkers_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    processDataWorkerResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGenericProfileActions_0():
    return self.genericProfileActions

func setGenericProfileActions_1(genericProfileActions):
    self.genericProfileActions = genericProfileActions

