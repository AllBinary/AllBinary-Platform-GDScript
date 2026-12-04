# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
class_name NullDropCellPositionGenerator
extends BaseDropCellPositionGenerator

const jinterfaces_NullDropCellPositionGenerator = " "
const jclassname_NullDropCellPositionGenerator = "org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator"
static var instance = null
static func jget_instance():
    jclinit_NullDropCellPositionGenerator()
    return instance
static func jset_instance(value):
    jclinit_NullDropCellPositionGenerator()
    instance = value
    return value

static var jclinitstate_NullDropCellPositionGenerator = false
static func jclinit_NullDropCellPositionGenerator():
    if jclinitstate_NullDropCellPositionGenerator:
        return
    jclinitstate_NullDropCellPositionGenerator = true
    instance = NullDropCellPositionGenerator.new().jinit_NullDropCellPositionGenerator_0()

func jfields_NullDropCellPositionGenerator():
    return self

func jinit_NullDropCellPositionGenerator_0():
    jclinit_NullDropCellPositionGenerator()
    super.jinit_BaseDropCellPositionGenerator_0()
    self.jfields_NullDropCellPositionGenerator()
    return self

static func getInstance_0():
    jclinit_NullDropCellPositionGenerator()
    return NullDropCellPositionGenerator.instance

