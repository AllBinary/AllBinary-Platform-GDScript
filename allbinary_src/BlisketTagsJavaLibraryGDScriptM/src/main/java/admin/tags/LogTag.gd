# Generated Code Do Not Modify
# package admin.tags
class_name LogTag
extends TableTag

const jinterfaces_LogTag = " "
const jclassname_LogTag = "admin.tags.LogTag"

func jfields_LogTag():
    return self

func jinit_LogTag_0():
    super.jinit_TableTag_0()
    self.jfields_LogTag()
    setTagHelperFactory_1(LogHelperFactory.new().jinit_LogHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(LogHelperFactory.new().jinit_LogHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

