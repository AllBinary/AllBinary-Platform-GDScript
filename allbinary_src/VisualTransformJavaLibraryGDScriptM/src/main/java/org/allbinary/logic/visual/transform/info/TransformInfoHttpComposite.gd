# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpComposite
extends JObject

const jinterfaces_TransformInfoHttpComposite = " "
const jclassname_TransformInfoHttpComposite = "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite"
var logUtil = null
var commonStrings = null
var transformInfoInterface = null

func jfields_TransformInfoHttpComposite():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TransformInfoHttpComposite_1(transformInfoInterface):
    super.jinit_JObject_0()
    self.jfields_TransformInfoHttpComposite()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.transformInfoInterface = transformInfoInterface
    return self

func getTransformInfoInterface_0():
    return self.transformInfoInterface

func getWeblisketSession_0():
    return WeblisketSession.new().jinit_WeblisketSession_2(getPropertiesHashMap_0(), getPageContext_0())

func getPageContext_0():
    return self.transformInfoInterface.getPageContext_0()

func getPropertiesHashMap_0():
    return self.transformInfoInterface.getPropertiesHashMap_0()

