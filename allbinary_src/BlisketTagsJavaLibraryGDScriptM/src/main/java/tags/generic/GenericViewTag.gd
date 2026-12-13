# Generated Code Do Not Modify
# package tags.generic
class_name GenericViewTag
extends TransformTag

const jinterfaces_GenericViewTag = " "
const jclassname_GenericViewTag = "tags.generic.GenericViewTag"
var logUtil = null
var output = null
var file = null

func jfields_GenericViewTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericViewTag_0():
    super.jinit_TransformTag_0()
    self.jfields_GenericViewTag()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setOutput_1(value):
    self.output = value
    getPropertiesHashMap_0().put_2(InputOutputTypeData.getInstance_0().NAME, self.output)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setFile_1(value):
    self.file = value
    getPropertiesHashMap_0().put_2(InputOutputTypeData.getInstance_0().FILE, self.file)
    if JThrowable.any_pending and JThrowable.pending != null: return

