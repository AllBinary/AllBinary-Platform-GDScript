# Generated Code Do Not Modify
# package admin.tags
class_name InitTag
extends TableTag

const jinterfaces_InitTag = " "
const jclassname_InitTag = "admin.tags.InitTag"

func jfields_InitTag():
    return self

func jinit_InitTag_0():
    super.jinit_TableTag_0()
    self.jfields_InitTag()
    setTagHelperFactory_1(InitHelperFactory.new().jinit_InitHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(InitHelperFactory.new().jinit_InitHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

