# Generated Code Do Not Modify
# package admin.tags
class_name AdminConfigurationTag
extends TableTag

const jinterfaces_AdminConfigurationTag = " "
const jclassname_AdminConfigurationTag = "admin.tags.AdminConfigurationTag"

func jfields_AdminConfigurationTag():
    return self

func jinit_AdminConfigurationTag_0():
    super.jinit_TableTag_0()
    self.jfields_AdminConfigurationTag()
    setTagHelperFactory_1(AdminConfigurationHelperFactory.new().jinit_AdminConfigurationHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(AdminConfigurationRequestHelperFactory.new().jinit_AdminConfigurationRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

