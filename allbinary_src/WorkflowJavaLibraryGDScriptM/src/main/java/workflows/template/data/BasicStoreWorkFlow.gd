# Generated Code Do Not Modify
# package workflows.template.data
class_name BasicStoreWorkFlow
extends BasicWorkFlow

const jinterfaces_BasicStoreWorkFlow = " StoreWorkFlowInterface "
const jclassname_BasicStoreWorkFlow = "workflows.template.data.BasicStoreWorkFlow"

func jfields_BasicStoreWorkFlow():
    return self

func jinit_BasicStoreWorkFlow_2(propertiesHashMap, pageContext):
    super.jinit_BasicWorkFlow_2(propertiesHashMap, pageContext)
    self.jfields_BasicStoreWorkFlow()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getStoreName_0():
    return getPropertiesHashMap_0().get_1(StoreFrontData.getInstance_0().NAME)

