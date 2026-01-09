//
//  ContentView.swift
//  cs193p_a1
//
//  Created by Yura on 18/12/25.
//

import SwiftUI
struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing:1, content: greetings)
    }

    @ViewBuilder //interpets the stuff inside of it as a list of Views, bag them up and put them in a bag of Legos. And return that.
    func greetings() -> some View { //TupleView<(Image, Text, Circle)> {
        Image(systemName: "globe")
        Text("greetings.")
        Text("howdy") //updated probably to: TupleView<(Image, Text, Text, Circle)>
        Circle()
    }

}

#Preview {
    ContentView()
}

//MARK: - Notes

//Preview canvas, show the ContentView. I has the name of the things that is on this file. This is not UI testing.
/*This is a comment*/

/*My code wants to use somebody's else's code. Swift can package all the SwiftUI stuff, they added all of it to SwiftUI.*/

/*struct is a keyword, data structure mecahnism in Swift. Struct is a container of a variable, they also have functions. This is not a class, swift has a class. Everything we build in our UI is a struct. ContentView is the name of this struct (struct Structname)*/

/*ContentView behaves like a View. There is no inheritence in a view. A View is a Protocol, a description of a behaviour. Swift is a POP. It's a list of functions, name of the functions and vars. we have to do something as a struct if we want to behave like a view. You have to do something to behave like a view. You also get all the benefits that a View "know"s how to do. View doesn't come for free.*/

/*To be a View you have to implement the variable var body. A variable - var variableName: type - */
/*Int is a concrete type. Int and String are stucts.*/

/*Swift variables always have a type. Swift is a strongly typed language, differently from python. Everything has to have a explicit type. All swift variables must have a value at all times.*/

/*We can have initializers. A different way to attibute a value to a variable.*/

/*var body: some View - some View means that this has to be a concrete type, it has to behave like a view. The actual concrete type is going to be determined by what's inside of its scope. It's a computed property, can be a property or computed propety. Every single time someone asks what the value of this var is, it runs the code. Swift is super efficient about only calling var body: some View only when something might have changed. */

/*Having a variable whose value is computed is common in Swift. A function that has no function that has no value, only a return. */

/*The computer will look at what's inside of the scope of body, and the compiler, the computer is goig to replace some View with that concrete type.*/

/* Image is a struct that behaves like a view, so are text and VStrack. So what is a struct that behaves like a view? They are rectangular areas on a screen that draw. They can receive multui touch event, slide and tap.*/

/*When we are creating a struct, we use their name and we give arguments to it in '( )'. Like: Text("Hello"). Some structs they will have no arguments, like Circle(). And sometimes the arguments have names, like: Image(systemName: "globe").*/

/*Vstack is a struct, has no parenthesis and has curly braces.*/

/*Legos can not only be the pieces we use to build a whole, it can also be a completed thing, like a helicopter Lego, which is still a Lego.*/

/*ContentView is made out of little legos, and is also a lego. LEGOS are views, lego brics are like circle, image. and Lego helicopter is a ContentView. */

//MARK: - Types of LEGOS.

/*VStack is a manual type of lego, because its only purpose in life is to put other legos together. As it stacks them vertically.*/

/*The curly brace in VStack is a bag of LEGO, a TupleView returns a view, is a View that holds other views. */

/*ContentView is a helicopter LEGO.*/

/*Image, Text as LEGO brics.*/

/*Option+click brings up documentation for that thing.*/

/*.center is the default*/

/*left and right, leading and trailing.*/

/*The default of spacing is literally the right amount of spacing for that platform. For apple watch there is a default. We should use as much of deafult in spacing as possible, so we get the right thing most of the time.*/

/*Swift is a functional language. () -> Content is a function type, is a type because comes after ':' We pass function to other function, or for the creation of the VStack, to do the behaviour we want that function to do.*/

/* The content thing is where content behaves as a view.*/

/*content has a type, the type of it is a function that takes no argument, that return a Content, that behaves as a view. Struct VStack has this Content, where content behaves behaves like a view. The function in the content argument of the VStack, is a function that returns something that behaves like a view.*/

/* func greetings() -> Text {     a function that takes no arguments and returns something that behaves like a Views.
 return Text("greetings.")
 }*/
