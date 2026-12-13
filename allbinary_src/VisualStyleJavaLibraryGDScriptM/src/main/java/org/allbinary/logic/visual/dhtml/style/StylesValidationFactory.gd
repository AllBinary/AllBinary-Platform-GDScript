# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style
class_name StylesValidationFactory
extends JObject

const jinterfaces_StylesValidationFactory = " "
const jclassname_StylesValidationFactory = "org.allbinary.logic.visual.dhtml.style.StylesValidationFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_StylesValidationFactory()
    return instance
static func jset_instance(value):
    jclinit_StylesValidationFactory()
    instance = value
    return value

static var jclinitstate_StylesValidationFactory = false
static func jclinit_StylesValidationFactory():
    if jclinitstate_StylesValidationFactory:
        return
    jclinitstate_StylesValidationFactory = true
    instance = StylesValidationFactory.new().jinit_StylesValidationFactory_0()

func jfields_StylesValidationFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_StylesValidationFactory()
    return StylesValidationFactory.instance

func jinit_StylesValidationFactory_0():
    jclinit_StylesValidationFactory()
    super.jinit_JObject_0()
    self.jfields_StylesValidationFactory()
    pass
    return self

func getInstance_1_Document(document):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nodeList = document.getElementsByTagName_1(StylesData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Style Present: ") + J.jstrs(XmlDocumentHelper.toString_1(document))), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Styles Present: ") + J.jstr(nodeList.getLength_0())), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var stylesNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var styleNodeList = DomSearchHelper.getAllNodes_2(StyleData.getInstance_0().NAME, stylesNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("Number Of Style Nodes Present: ") + J.jstr(styleNodeList.size_0())), self, commonStrings.GET_INSTANCE)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if true:
                var styleNodesIndex = 0
                while (styleNodesIndex < styleNodeList.size_0()):
                    var styleNode = styleNodeList.get_1(styleNodesIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var cssElementStyleNodeList = DomSearchHelper.getAllNodes_2(CssElementData.getInstance_0().NAME, styleNode.getChildNodes_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                        self.logUtil.putF_3((J.jstrs("Number Of Element Nodes Present: ") + J.jstr(cssElementStyleNodeList.size_0())), self, commonStrings.GET_INSTANCE)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    return CssElementsValidationFactory.getInstance_1(cssElementStyleNodeList)
                    styleNodesIndex = J.jint(styleNodesIndex + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3("No Style Present", self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BasicArrayListD.new().jinit_BasicArrayListD_0()

static func getInstance_1_HashMap(hashMap):
    jclinit_StylesValidationFactory()
    var stylesDocument = hashMap.get_1(NameSpaceRequestParamData.DOCUMENT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StylesValidationFactory.getInstance_0().getInstance_1_Document(stylesDocument)

