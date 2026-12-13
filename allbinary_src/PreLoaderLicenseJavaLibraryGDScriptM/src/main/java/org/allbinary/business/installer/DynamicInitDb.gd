# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name DynamicInitDb
extends InitDb

const jinterfaces_DynamicInitDb = " "
const jclassname_DynamicInitDb = "org.allbinary.business.installer.DynamicInitDb"

func jfields_DynamicInitDb():
    return self

func jinit_DynamicInitDb_1(abeClientInformation):
    super.jinit_InitDb_0()
    self.jfields_DynamicInitDb()
    setHelper_1(InitDbHelperFactory.getInstance_1(abeClientInformation))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_DynamicInitDb_2(abeClientInformation, databaseConnectionInfoInterface):
    super.jinit_InitDb_0()
    self.jfields_DynamicInitDb()
    setHelper_1(InitDbHelperFactory.getInstance_2(abeClientInformation, databaseConnectionInfoInterface))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

