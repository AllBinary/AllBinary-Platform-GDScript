# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name SimplePathFinderGraphVisitorFactory
extends PathFinderGraphVisitorFactoryBase

const jinterfaces_SimplePathFinderGraphVisitorFactory = " "
const jclassname_SimplePathFinderGraphVisitorFactory = "org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory"
var edgeMinimum = 0
var minPathWeight = 0
var maxPathWeight = 0

func jfields_SimplePathFinderGraphVisitorFactory():
    return self

func jinit_SimplePathFinderGraphVisitorFactory_3(edgeMinimum, minPathWeight, maxPathWeight):
    super.jinit_PathFinderGraphVisitorFactoryBase_0()
    self.jfields_SimplePathFinderGraphVisitorFactory()
    self.edgeMinimum = edgeMinimum
    self.minPathWeight = minPathWeight
    self.maxPathWeight = maxPathWeight
    return self

func getInstance_1(geographicMapInterface):
    return BasePathFinderGraphVisitor.new().jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, self.edgeMinimum, self.minPathWeight, self.maxPathWeight)

