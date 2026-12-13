# Generated Code Do Not Modify
# package admin.tags
class_name WorkFlowTag
extends TableTag

const jinterfaces_WorkFlowTag = " "
const jclassname_WorkFlowTag = "admin.tags.WorkFlowTag"

func jfields_WorkFlowTag():
    return self

func jinit_WorkFlowTag_0():
    super.jinit_TableTag_0()
    self.jfields_WorkFlowTag()
    setTagHelperFactory_1(WorkFlowHelperFactory.new().jinit_WorkFlowHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(WorkFlowHelperFactory.new().jinit_WorkFlowHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

