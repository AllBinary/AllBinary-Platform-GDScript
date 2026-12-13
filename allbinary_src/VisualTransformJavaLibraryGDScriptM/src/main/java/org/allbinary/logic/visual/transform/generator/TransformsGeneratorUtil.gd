# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.generator
class_name TransformsGeneratorUtil
extends JObject

const jinterfaces_TransformsGeneratorUtil = " "
const jclassname_TransformsGeneratorUtil = "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_TransformsGeneratorUtil()
    return instance
static func jset_instance(value):
    jclinit_TransformsGeneratorUtil()
    instance = value
    return value

static var jclinitstate_TransformsGeneratorUtil = false
static func jclinit_TransformsGeneratorUtil():
    if jclinitstate_TransformsGeneratorUtil:
        return
    jclinitstate_TransformsGeneratorUtil = true
    instance = TransformsGeneratorUtil.new().jinit_TransformsGeneratorUtil_0()

func jfields_TransformsGeneratorUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformsGeneratorUtil()
    return TransformsGeneratorUtil.instance

func jinit_TransformsGeneratorUtil_0():
    jclinit_TransformsGeneratorUtil()
    super.jinit_JObject_0()
    self.jfields_TransformsGeneratorUtil()
    pass
    return self

func generateComponentsFromObjectConfig_3(abeClientInformation, transformInfoInterface, group):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Started Group: ") + J.jstrs(group)), self, "generateComponentsFromObjectConfig(2)")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = generateComponentsFromObjectConfig_4(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("End Group: ") + J.jstrs(group)), self, "generateComponentsFromObjectConfig(2)")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return result

func generateComponentsFromObjectConfig_4(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Started Group: ") + J.jstrs(group)), self, "generateComponentsFromObjectConfig()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigComponentVector = transformInfoObjectConfigInterface.getTransformsGroup_1(group)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("Processing ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(transformInfoObjectConfigComponentVector.size_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" Components Group: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(group)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "generateComponentsFromObjectConfig()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (transformInfoObjectConfigComponentVector.size_0() < 1):
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Pages Generated For Template."))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = transformInfoObjectConfigComponentVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var transformInfoObjectConfigComponent = transformInfoObjectConfigComponentVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            TransformGeneratorUtil.getInstance_0().generate_3(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Done Group: ") + J.jstrs(group)), self, "generateComponentsFromObjectConfig()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("<!-- Generated all template views successfully for View: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(transformInfoInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("-->")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

