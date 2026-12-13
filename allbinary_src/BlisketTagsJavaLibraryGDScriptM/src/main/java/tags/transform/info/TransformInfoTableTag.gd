# Generated Code Do Not Modify
# package tags.transform.info
class_name TransformInfoTableTag
extends TableTag

const jinterfaces_TransformInfoTableTag = " "
const jclassname_TransformInfoTableTag = "tags.transform.info.TransformInfoTableTag"

func jfields_TransformInfoTableTag():
    return self

func jinit_TransformInfoTableTag_0():
    super.jinit_TableTag_0()
    self.jfields_TransformInfoTableTag()
    setTagHelperFactory_1(TransformInfoHelperFactory.new().jinit_TransformInfoHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

