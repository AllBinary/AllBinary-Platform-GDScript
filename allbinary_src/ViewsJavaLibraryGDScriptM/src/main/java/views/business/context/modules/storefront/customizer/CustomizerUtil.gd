# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer
class_name CustomizerUtil
extends JObject

const jinterfaces_CustomizerUtil = " "
const jclassname_CustomizerUtil = "views.business.context.modules.storefront.customizer.CustomizerUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_CustomizerUtil()
    return instance
static func jset_instance(value):
    jclinit_CustomizerUtil()
    instance = value
    return value

static var jclinitstate_CustomizerUtil = false
static func jclinit_CustomizerUtil():
    if jclinitstate_CustomizerUtil:
        return
    jclinitstate_CustomizerUtil = true
    instance = CustomizerUtil.new().jinit_CustomizerUtil_0()

func jfields_CustomizerUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_CustomizerUtil()
    return CustomizerUtil.instance

func jinit_CustomizerUtil_0():
    jclinit_CustomizerUtil()
    super.jinit_JObject_0()
    self.jfields_CustomizerUtil()
    pass
    return self

func getTransformInfoInterfaceToCustomize_2(customizerTransformInfoInterface, transformInfoInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(customizerTransformInfoInterface.getName_0())), self, "getTransformInfoInterfaceToCustomize()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewName = transformInfoInterface.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var httpTransformInfoInterface = customizerTransformInfoInterface
    var customizedTransformInfoInterface = transformInfoEntityInterface.get_3(viewName, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return customizedTransformInfoInterface

func getTransformInfoObjectConfigComponentNodesToCustomize_2(customizerTransformInfoInterface, transformInfoInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(customizerTransformInfoInterface.getName_0())), self, "getTransformInfoObjectConfigComponentNodesToCustomize()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewName = transformInfoInterface.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var httpTransformInfoInterface = customizerTransformInfoInterface
    var customizedTransformInfoInterface = transformInfoEntityInterface.get_3(viewName, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getTransformInfoObjectConfigComponentNodes_1(customizedTransformInfoInterface)

func getTransformInfoObjectConfigComponentNodes_1(transformInfoInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "getTransformInfoObjectConfigComponentNodes()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return transformInfoObjectConfigInterface.getTransforms_0()

func getTransformInfoObjectConfigGroupComponentNodes_1(transformInfoInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "getTransformInfoObjectConfigComponentNodes()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return transformInfoObjectConfigInterface.getGroupTransforms_0()

func insert_2(transformInfoInterface, domNodeInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "insert()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allViewsToBeModified = getTransformInfoObjectConfigGroupComponentNodes_1(transformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    document.appendChild_1(domNodeInterface.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var documentString = XmlDocumentHelper.toString_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        stringBuffer.append_1("Total Views For Modification: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.appendint_1(allViewsToBeModified.size_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(" New Xml/Data: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(documentString)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "insert()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    transformInfoInterface.setData_1(documentString)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = allViewsToBeModified.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var transformInfo = allViewsToBeModified.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var viewNameOfViewToBeModified = transformInfo.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(transformInfoInterface.getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(" is modifying view: ")
                if JThrowable.any_pending and JThrowable.pending != null: return
                stringBuffer.append_1(viewNameOfViewToBeModified)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "insert()")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            var httpTransformInfoInterface = transformInfoInterface
            var specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (specifiedTransformInfoInterface == null):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    stringBuffer.delete_2(0, stringBuffer.length_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(transformInfoInterface.getName_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(" is unable to add data to view: ")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(viewNameOfViewToBeModified)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(" since it does not exist")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "insert()")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    self.logUtil.putF_3((J.jstrs((J.jstrs(transformInfoInterface.getName_0()) + J.jstrs(" is adding data to view: "))) + J.jstrs(viewNameOfViewToBeModified)), self, "insert()")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                    stringBuffer.delete_2(0, stringBuffer.length_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(viewNameOfViewToBeModified)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(" is changing data in ")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(J.d_toString_0(specifiedTransformInfoInterface.getDataFilePath_0()))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(" to the following data:\n")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    stringBuffer.append_1(documentString)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "insert()")
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                write_2(specifiedTransformInfoInterface, documentString)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_2(specifiedTransformInfoInterface, documentString):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(specifiedTransformInfoInterface.getName_0())), self, "write()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    specifiedTransformInfoInterface.setData_1(documentString)
    if JThrowable.any_pending and JThrowable.pending != null: return
    transformInfoEntityInterface.update_1(specifiedTransformInfoInterface.toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getViewDataForComponentsInObjectConfig_1(transformInfoInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "getViewDataForComponentsInObjectConfig()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allViewsToBeModified = transformInfoObjectConfigInterface.getGroupTransforms_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = allViewsToBeModified.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var nextTransformInfoInterface = allViewsToBeModified.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var viewNameOfViewToBeModified = nextTransformInfoInterface.getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var httpTransformInfoInterface = transformInfoInterface
            var specifiedTransformInfoInterface = transformInfoEntityInterface.get_3(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap_0(), httpTransformInfoInterface.getPageContext_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return specifiedTransformInfoInterface.getDataDocument_0()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1("No Components Specified in ObjectConfig"))
    return J.jnil()

