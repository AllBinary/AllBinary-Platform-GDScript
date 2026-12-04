# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
class_name PreGameLockableFormPaintableFactory
extends ItemPaintableFactory

const jinterfaces_PreGameLockableFormPaintableFactory = " "
const jclassname_PreGameLockableFormPaintableFactory = "org.allbinary.game.displayable.canvas.PreGameLockableFormPaintableFactory"
var lockedIndex = 0

func jfields_PreGameLockableFormPaintableFactory():
    return self

func jinit_PreGameLockableFormPaintableFactory_1(lockedIndex):
    super.jinit_ItemPaintableFactory_0()
    self.jfields_PreGameLockableFormPaintableFactory()
    self.lockedIndex = lockedIndex
    return self

func getInstanceItemPaintable_1(paintableForm):
    return PreGameLockablePaintable.new().jinit_PreGameLockablePaintable_2(paintableForm, self.lockedIndex)

