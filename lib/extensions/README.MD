# Extensions - docs
* set of useful extensions & widgets and helper functions which speeds the development *

## Future extensions

**AsyncSnapshot.ready**
instead of checking if(snapshot.hasData && connectionState == ConnectionsState.done)
you can use ready getter like so: if(snapshot.ready)

**AsyncSnapshot.connectionDone**
instead of checking if(connectionState == ConnectionsState.done)
you can use connectionDone getter like so: if(snapshot.connectionDone)

## List extensions

**List.lastIndex**
Instead of getting the list's last index using list.length-1
You can call lastIndex getter directly like: list.lastIndex

## Object extensions

**Object?.isNull**
Instead of checking if an object is null like this: if(object == null)
You can just call getter like this: if(object.isNull) on any nullable object

**Object?.isNotNull**
Instead of checking if an object is not null like this: if(object != null)
You can just call getter like this: if(object.isNotNull) on any nullable object

## State extensions

**State.screenSize**
To get screen size anywhere inside a state, no need to call MediaQuery just call
screenSize getter


**State.showSnackBar()**
To show snackBar anywhere inside a state just call showSnackBar()

## StatelessWidget extensions

**StatelessWidget.screenSize()**
To get screen size even inside a StatelessWidget just call the function screenSize(context)

**StatelessWidget.showSnackBar()**
To show snackBar anywhere inside a StatelessWidget just call showSnackBar()

## String extensions

**String.isNullOrEmpty**
To check if a nullable string is string or empty just call string.isNullOrEmpty on any 
nullable String

## Widget extensions

**Widget.center()**
To center a widget just call widget.center() instead of wrapping it inside Center() widget

**Widget.expand()**
To make a widget expand inside a column or row, just call widget.expand(),you can also specify flex.
No need to wrap it inside Expanded() widget

**Widget.expandIf()**
To make a widget expand inside a column or row only when a condition is met, just call widget.expandIf()
passing the condition and an optional flex.
No need to wrap it inside Expanded() widget


**Widget.makeItFlexible()**
To make a widget flexible, just call widget.makeItFlexible() passing an optional flex.
No need to wrap it inside Flexible() widget

**Widget.align()**
To align a widget, you can directly call widget.align() passing the desired alignment.
No need to wrap it inside an Align() widget.

**Widget.paddingAll()**
If you want to give a widget an equal padding in all directions, just call widget.paddingAll()
passing the desired padding. No need to wrap it inside a Padding() widget.

**Widget.paddingOnly()**
If you want to give a widget padding in a specific directions, just call widget.paddingOnly()
passing the desired padding. No need to wrap it inside a Padding() widget.

**Widget.paddingSymmetric()**
If you want to give a widget a symmetric padding, just call widget.paddingSymmetric()
passing the desired padding. No need to wrap it inside a Padding() widget.






# Widgets docs

## Space widgets

**verticalSpace()**
If you want to add extra space inside a column, you can use more readable widget verticalSpace()
passing the desired space amount, instead of using SizedBox

**horizontalSpace()**
If you want to add extra space inside a row, you can use more readable widget horizontalSpace()
passing the desired space amount, instead of using SizedBox

## Indicator widget

If you want to add a line indicator like the horizontal line in top of bottom sheet, you can
use this Indicator widget, support also vertical direction and more customizations.

## FutureWidget widget

If you want to add a FutureBuilder but interested only by loading and loaded state of the future,
use FutureWidget instead

## Conditions widget

**conditionWidget()**
If you want to show a widget when a condition is met otherwise show another widget, then use
conditionWidget() providing the condition and widgets to display in both cases.

**condition()**
This function is similar to conditionWidget() but its a generic type you can return any type.

**singleConditionWidget()**
Same as conditionWidget but takes in a widget which is returned only if the condition is true, 
otherwise a sizedBox is returned instead automatically 

## NativeAlertDialog widget
A widget which displays either AlertDialog on android or CupertinoAlertDialog on iOS
Takes similar parameters except for actions and a custom style for both android and iOS

## NativeModalBottomSheet widget
A widget which return either BottomSheet on android or CupertinoActionSheet on iOS
parameters specific for android are prefixed with android, and those for iOS are prefixed with iOS

## PlatformWidget widget
A widget which returns each specific given widget as parameter on its corresponding OS
Used to achieve native feeling of the app, for example: displays ElevatedButton on android and 
CupertinoButton on iOS




# Functions docs

## delay
Instead of using await Future.delayed(Duration()), you can use directly await delay() 
providing seconds and/or millis

## delayDuration
Instead of using await Future.delayed(Duration()), you can use directly await delayDuration()
providing the duration

## showNativeModalBottomSheet
Depending on the device's OS it calls either showModalBottomSheet on android or showCupertinoModalPopup
on iOS, its builder must return NativeModalBottomSheet

## showNativeAlertDialog
Depending on the device's OS it calls either showDialog on android or showCupertinoDialog on iOS
its builder must return NativeAlertDialog