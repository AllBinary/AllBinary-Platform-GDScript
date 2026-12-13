# Generated Code Do Not Modify
# package org.allbinary.business.context
class_name AbContext
extends JObject

const jinterfaces_AbContext = " "
const jclassname_AbContext = "org.allbinary.business.context.AbContext"
var logUtil = null
var commonStrings = null
var propertiesHashMap = null
var pageContext = null

func jfields_AbContext():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AbContext_2(propertiesHashMap, pageContext):
    super.jinit_JObject_0()
    self.jfields_AbContext()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.propertiesHashMap = propertiesHashMap
    self.pageContext = pageContext
    return self

func getWeblisketSession_0():
    return WeblisketSession.new().jinit_WeblisketSession_2(self.propertiesHashMap, self.pageContext)

func getPageContext_0():
    return self.pageContext

func getPropertiesHashMap_0():
    return self.propertiesHashMap

