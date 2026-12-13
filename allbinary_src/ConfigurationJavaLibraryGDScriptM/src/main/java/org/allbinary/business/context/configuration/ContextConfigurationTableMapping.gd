# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
class_name ContextConfigurationTableMapping
extends JObject

const jinterfaces_ContextConfigurationTableMapping = " TableMappingInterface "
const jclassname_ContextConfigurationTableMapping = "org.allbinary.business.context.configuration.ContextConfigurationTableMapping"
var contextConfigurationInterface = null

func jfields_ContextConfigurationTableMapping():
    return self

func jinit_ContextConfigurationTableMapping_1(contextConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_ContextConfigurationTableMapping()
    self.contextConfigurationInterface = contextConfigurationInterface
    return self

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getKey_0():
    return ContextConfigurationData.getInstance_0().NAME

func toVector_0():
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return vector

