# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpStoreFactory
extends JObject

const jinterfaces_TransformInfoHttpStoreFactory = " TransformInfoFactoryInterface "
const jclassname_TransformInfoHttpStoreFactory = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory"
static var instance = null
static func jget_instance():
    jclinit_TransformInfoHttpStoreFactory()
    return instance
static func jset_instance(value):
    jclinit_TransformInfoHttpStoreFactory()
    instance = value
    return value

static var jclinitstate_TransformInfoHttpStoreFactory = false
static func jclinit_TransformInfoHttpStoreFactory():
    if jclinitstate_TransformInfoHttpStoreFactory:
        return
    jclinitstate_TransformInfoHttpStoreFactory = true
    instance = TransformInfoHttpStoreFactory.new().jinit_TransformInfoHttpStoreFactory_0()

func jfields_TransformInfoHttpStoreFactory():
    return self

static func getInstance_0():
    jclinit_TransformInfoHttpStoreFactory()
    return TransformInfoHttpStoreFactory.instance

func jinit_TransformInfoHttpStoreFactory_0():
    jclinit_TransformInfoHttpStoreFactory()
    super.jinit_JObject_0()
    self.jfields_TransformInfoHttpStoreFactory()
    pass
    return self

func getInstance_3(databaseHashMap, propertiesHashMap, pageContext):
    return TransformInfoHttpStore.new().jinit_TransformInfoHttpStore_3(databaseHashMap, propertiesHashMap, pageContext)

