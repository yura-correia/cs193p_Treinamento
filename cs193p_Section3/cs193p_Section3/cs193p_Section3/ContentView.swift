//
//  ContentView.swift
//  cs193p_CodeBreaker_v1
//
//  Created by Yura on 19/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            pegs(colors: [.red, .red, .green, .yellow])
            pegs(colors: [.red, .blue, .green, .red])
            pegs(colors: [.red, .yellow, .green, .blue])


        }
        .padding()
    }

    func pegs(colors: Array<Color> ) -> some View {
        HStack {
            ForEach(colors.indices, id: \.self) { index in

                RoundedRectangle(cornerRadius: 10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(colors[index])
                //crio uma view para cada cor, a cor é meu norte.
            }
            MatchMarkers(matches: [.exact, .inexact, .nomatch, .exact])
        }
    }
}




#Preview {
    ContentView()
}

//MARK: - Notes

/*
 Decomposition: Taking a big view, and decomposing it into smaller pieces. Which is a common practice in SwiftUI. Gigantic var bodies will add strain to your compiler, might give up and not go through the whole code because of the length in each file.

 Arguments: name + ': and the type.

 [Color] = [] - this is an array of colors.

 When calling a function, we must provide the arguments.

 When wanting to get something from an array you say the name and the into the array.

 Color is a struct, and the colors, variables, are defined on the types itself, static vars. They are vars on the color type.

 Let means read only, var is variable.

 Strongly typed language, types have to be so explicitly said all the time. Swift does type inference, infer the type based on the context.

 Inside of a view builder we can use ifs and lets, or switch - apart from views.

 Another bag of lego, for each, build a view for each of those colors

 ForEach takes basically 3 arguments: the array of things you want to do something for each of, the name of a variable for each can call to get an unique  identifier - swift builds views for each of them, so it need a way to identify them, specially for animation. 'id' identifier - id: \.self - identifier that means itself.

 Indices, a var on array that gives us a collection of the indexes. ex: quantidade =4, indices: 0,1,2,3. Range, collection.

 The last argument is content: { index in - content builds views, and index in is asking me: which one.


 struct ContentView: View {
     var body: some View {
         VStack {
             pegs(colors: [.red, .green, .green, .yellow])
             pegs(colors: [.red, .blue, .green, .red])
             pegs(colors: [.red, .yellow, .green, .blue])
         }
         .padding()
     }

     func pegs(colors: Array<Color> ) -> some View {
         HStack {
             ForEach(colors.indices, id: \.self) { index in
                 Circle().foregroundStyle(colors[index])
                 //crio uma view para cada cor, a cor é meu norte.
             }
         }
     }
 }

 Shape modifier

 RoundedRectangle is a shape, behaves like a view and has many modifiers we can add to it, aspectRatio(the ratio, contentMode (fill or fit)), fit means make this aspect ratio and fit it in the space provided for you, and fill means it this aspect and use all the space provided to you, even if it spills over.

 Drawing outside your bounds is perfectly allowed, if i have a 2:1 rectangle and I use a view modifier, it will draw outside.

.primary - color to use for the primary content, primary color in white is black and vice versa.

 strokeBorder is a view thing, and not a circle thing, which is why we end up using aspectRatio.

 Enum - kind of data struct, it has no store vars, it has cases, unique cases.
 */


