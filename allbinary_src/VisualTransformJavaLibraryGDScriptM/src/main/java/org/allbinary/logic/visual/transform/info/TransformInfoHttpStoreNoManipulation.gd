# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpStoreNoManipulation
extends TransformInfoHttpStore

const jinterfaces_TransformInfoHttpStoreNoManipulation = " "
const jclassname_TransformInfoHttpStoreNoManipulation = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation"

func jfields_TransformInfoHttpStoreNoManipulation():
    return self

func jinit_TransformInfoHttpStoreNoManipulation_2(propertiesHashMap, pageContext):
    super.jinit_TransformInfoHttpStore_2(propertiesHashMap, pageContext)
    self.jfields_TransformInfoHttpStoreNoManipulation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setObjectConfigFile_1(value):
    setObjectConfigFileName_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setObjectConfigInterface_1(TransformInfoObjectConfigNoManipulationFactory.getInstance_0().getInstance_2(self, getObjectConfigFilePath_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setObjectConfig_1(value):
    JThrowable.jraise(Exception.new().jinit_Exception_1("Should not set from config"))
    return

