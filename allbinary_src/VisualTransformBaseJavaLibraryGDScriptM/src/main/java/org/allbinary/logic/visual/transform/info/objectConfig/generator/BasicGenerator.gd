# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
class_name BasicGenerator
extends TransformInfoObjectConfigGenerator

const jinterfaces_BasicGenerator = " "
const jclassname_BasicGenerator = "org.allbinary.logic.visual.transform.info.objectConfig.generator.BasicGenerator"
var logUtil = null

func jfields_BasicGenerator():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicGenerator_0():
    super.jinit_TransformInfoObjectConfigGenerator_0()
    self.jfields_BasicGenerator()
    pass
    return self

func process_1(input):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3("Processing", self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return input

