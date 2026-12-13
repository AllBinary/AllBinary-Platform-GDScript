# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer
class_name StoreCustomizerComponentUtil
extends JObject

const jinterfaces_StoreCustomizerComponentUtil = " "
const jclassname_StoreCustomizerComponentUtil = "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_StoreCustomizerComponentUtil()
    return instance
static func jset_instance(value):
    jclinit_StoreCustomizerComponentUtil()
    instance = value
    return value

static var jclinitstate_StoreCustomizerComponentUtil = false
static func jclinit_StoreCustomizerComponentUtil():
    if jclinitstate_StoreCustomizerComponentUtil:
        return
    jclinitstate_StoreCustomizerComponentUtil = true
    instance = StoreCustomizerComponentUtil.new().jinit_StoreCustomizerComponentUtil_0()

func jfields_StoreCustomizerComponentUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_StoreCustomizerComponentUtil()
    return StoreCustomizerComponentUtil.instance

func jinit_StoreCustomizerComponentUtil_0():
    jclinit_StoreCustomizerComponentUtil()
    super.jinit_JObject_0()
    self.jfields_StoreCustomizerComponentUtil()
    pass
    return self

func generate_2(abeClientInformation, transformInfoInterface):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Generating Modified Views For: ") + J.jstrs(transformInfoInterface.getName_0())), self, "generateModifiedViews()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var customizerUtil = CustomizerUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allCustomizedViews = customizerUtil.getTransformInfoObjectConfigGroupComponentNodes_1(transformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = allCustomizedViews.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var nextTransformInfoInterface = allCustomizedViews.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var allViewsToBeModified = customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize_2(transformInfoInterface, nextTransformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("View or component that was modified by a Customizer: ") + J.jstrs(nextTransformInfoInterface.getName_0())), self, "generateModifiedViews()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            generate_3(abeClientInformation, transformInfoInterface, allViewsToBeModified)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().EMPTY_STRING

func generate_3(abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector):
    var customizerUtil = CustomizerUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = allViewsToBeModifiedVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var nextTransformInfoInterface = allViewsToBeModifiedVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var specifiedTransformInfoInterface = customizerUtil.getTransformInfoInterfaceToCustomize_2(transformInfoInterface, nextTransformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                self.logUtil.putF_3((J.jstrs("Retrieved: ") + J.jstrs(specifiedTransformInfoInterface.getName_0())), self, "generateModifiedViews()")
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            TransformGeneratorUtil.getInstance_0().generate_3(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

