//
//  ContentView.swift
//  cs193p_l2
//
//  Created by Yura on 19/12/25.
//

import SwiftUI

struct ContentView: View { //helicopter view
    var body: some View { //bag of views, how to build bigger and bigger views
        VStack { //instruction manual view, with three arguments, content is there. If we have a function in the last argument, we can just not write it explicitly, because it's implicitly there, and not write the parenthesis. That's the only scenario in which we can do that. We add the '{', our bigger view, our bag of legos view, because on our third argument we have a function, content, which has an @ ViewBuilder
            Image(systemName: "globe")
            Text("greetings.") // bric of views.
            Text("howdy!")
            Circle()
        }

    }


}

#Preview {
    ContentView()
}

//MARK: - Notes

/*struct ContentView: View { //helicopter view
 var body: some View { //bag of views, how to build bigger and bigger views
     VStack { //instruction manual view, with three arguments, content is there. If we have a function in the last argument, we can just not write it explicitly, because it's implicitly there, and not write the parenthesis. That's the only scenario in which we can do that. We add the '{', our bigger view, our bag of legos view, because on our third argument we have a function, content, which has an @ ViewBuilder
         Image(systemName: "globe")
         Text("greetings.") // bric of views.
         Text("howdy!")
         Circle()
     }
 }
*/

/*We have our ViewBuilders, our bag of legos, and we hand it over to our VStacks, ZStacks and all our other instruction manual views.*/

/*View modifiers are functions that are added to the View Protocol (behaviour, behave like a view). If someone behaves like a View, there are function implementations that they can have. View has 100s of fuctions that they can use */

//To call a function in Swift you say '.' + nameOfTheFunction(arguments: names)

//.font(.largeTitle) takes an argument and returns some View, modified text - a text that has been modified to have that font.

//Our VStack and its viewbuilder, its bag of legos

//We could call .font in a Circle(), for example, only because Circle behaves like a View. But that will do nothing, because there is not implementation to modify a circle using that function.

//We can modify our System Images using font funcs, because system images will usually track letter sizes.

//If I add a text func/modifier to a VStack is passes that modification to the tiny legos in the bag of legos that VStack has (content).

//With time we can learn which view modifiers can be used where, where things will make more sense. Like a padding modifier added to a VStack, it modifies all elements in the VStack, adding padding all around the little legos, not inbetween them.

//Modifiers are prioritized through the order we'll see them written in.
