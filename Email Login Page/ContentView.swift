//
//  ContentView.swift
//  Email Login Page
//
//  Created by Ghost on 2026/12/01.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Home()
    }
}

struct Home: View {
    

    
    var body: some View {
        VStack{
            
            NavigationView{
                ZStack{
                    NavigationLink(
                        destination: SignUp(),
                        isActive: /*@START_MENU_TOKEN@*/.constant(true)/*@END_MENU_TOKEN@*/,
                        label: {
                            /*@START_MENU_TOKEN@*/Text("Navigate")/*@END_MENU_TOKEN@*/
                        })

                }
            }
            
        }
    }
}

struct Login: View {
    @State var color = Color.black.opacity(0.7)
    @State var email = ""
    @State var pass = ""
    @State var visible = false
    var body: some View {
        
        ZStack(alignment: .topTrailing){
            GeometryReader{_ in
                
                VStack{
                    Spacer()
                    
                    Image(systemName: "heart.fill")
                        .font(.largeTitle)
                    
                    
                    Text("Log into your account")
                        .font(.title)
                        .fontWeight(.black)
                        .foregroundColor(self.color)
                        .padding(.top, 35)
                    
                    TextField("Email", text: self.$email)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 4).stroke(self.email != "" ? Color("color") : self.color,lineWidth: 2))
                        .padding(.top, 25)
                    
                    HStack(spacing: 15){
                        VStack{
                            if self.visible{
                                TextField("Password", text: self.$pass)
                            } else {
                                SecureField("Password", text: self.$pass)
                            }
                        }
                        Button(action: {
                            self.visible.toggle()
                        }, label: {
                            Image(systemName: self.visible ? "eye.slash.fill" : "eye.fill")
                                .foregroundColor(self.color)
                        })
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 4).stroke(self.pass != "" ? Color("color") : self.color,lineWidth: 2))
                    .padding(.top, 25)
                    
                    HStack{
                        Spacer()
                        
                        Button(action: {
                        
                        }, label: {
                            Text("Forget Password")
                                .fontWeight(.bold)
                                .foregroundColor(Color("color"))
                        })
                    }
                    .padding(.top, 20)
                    
                    Button(action: {
                        
                    }, label: {
                        Text("Log in")
                            .foregroundColor(.white)
                            .padding(.vertical)
                            .frame(width: UIScreen.main.bounds.width - 50)
                    })
                    .background(Color("color"))
                    .cornerRadius(10)
                    .padding(.top, 20)
                    
                    Spacer()
                }
                .padding(.horizontal, 25)
                
            }
            
            Button(action: {
                
            }, label: {
                Text("Register")
                    .fontWeight(.bold)
                    .foregroundColor(Color("color"))
            })
            .padding()
        }
    }
}

struct SignUp: View {
    @State var color = Color.black.opacity(0.7)
    @State var email = ""
    @State var pass = ""
    @State var repass = ""
    @State var visible = false
    @State var revisible = false
    var body: some View {
        
        ZStack(alignment: .topLeading){
            GeometryReader{_ in
                
                VStack{
                    Spacer()
                    
                    Image(systemName: "heart.fill")
                        .font(.largeTitle)
                    
                    
                    Text("Log into your account")
                        .font(.title)
                        .fontWeight(.black)
                        .foregroundColor(self.color)
                        .padding(.top, 35)
                    
                    TextField("Email", text: self.$email)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 4).stroke(self.email != "" ? Color("color") : self.color,lineWidth: 2))
                        .padding(.top, 25)
                    
                    HStack(spacing: 15){
                        VStack{
                            if self.revisible{
                                TextField("Re-Enter", text: self.$repass)
                            } else {
                                SecureField("Re-Enter", text: self.$repass)
                            }
                        }
                        Button(action: {
                            self.revisible.toggle()
                        }, label: {
                            Image(systemName: self.revisible ? "eye.slash.fill" : "eye.fill")
                                .foregroundColor(self.color)
                        })
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 4).stroke(self.repass != "" ? Color("color") : self.color,lineWidth: 2))
                    .padding(.top, 25)
                    
                    Button(action: {
                        
                    }, label: {
                        Text("Register")
                            .foregroundColor(.white)
                            .padding(.vertical)
                            .frame(width: UIScreen.main.bounds.width - 50)
                    })
                    .background(Color("color"))
                    .cornerRadius(10)
                    .padding(.top, 20)
                    
                    Spacer()
                }
                .padding(.horizontal, 25)
                
            }
            
            Button(action: {
                
            }, label: {
                Image(systemName: "chevron.left")
                    .font(.title)
                    .foregroundColor(Color("color"))
            })
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
