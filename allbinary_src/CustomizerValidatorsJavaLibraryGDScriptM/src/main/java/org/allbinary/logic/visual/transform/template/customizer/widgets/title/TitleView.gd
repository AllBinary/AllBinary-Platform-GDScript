# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
class_name TitleView
extends JObject

const jinterfaces_TitleView = " DomNodeInterface "
const jclassname_TitleView = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView"
var logUtil = null
var commonStrings = null
var title = null
static var NAME = "None"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_TitleView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TitleView_0():
    super.jinit_JObject_0()
    self.jfields_TitleView()
    self.title = TitleView.NAME
    return self

func jinit_TitleView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_TitleView()
    var titleTextNode = DomSearchHelper.getNode_2(TitleData.getInstance_0().TEXT, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var valueNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), titleTextNode.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.title = DomNodeHelper.getTextNodeValue_1(valueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if StringValidationUtil.getInstance_0().isEmpty_1(self.title):
        self.title = TitleView.NAME
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Title: ") + J.jstr(getTitle_0())), self, "Consructor()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TitleView_1_HashMap(hashMap):
    super.jinit_JObject_0()
    self.jfields_TitleView()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTitle_0():
    return self.title

func getFormData_1(hashMap):
    self.title = hashMap.get_1(TitleData.getInstance_0().TEXT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if StringValidationUtil.getInstance_0().isEmpty_1(self.title):
        self.title = TitleView.NAME
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(TitleData.getInstance_0().TEXT, getTitle_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("TitleView HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toXmlNode()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNameValueNodes_3(document, TitleData.getInstance_0().NAME, hashMap)

