import SwiftUI

struct SignInPage: View {
    @Binding var isSignedIn: Bool
    @State private var username = ""
    @State private var password = ""
    @StateObject private var signInViewModel = SignInViewModel(repo: SignInAndRegisterRepo())
    var body: some View {
        NavigationStack {
            ZStack {
                Image("Login 2").resizable()
                VStack {
                    Spacer()
                    Text("Welcome To Bookshelf")
                        .font(.system(size: 40, weight: .bold)).multilineTextAlignment(.center)
                    Spacer()
                    TextField("Username", text: $username)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .autocapitalization(.none)
                        .disableAutocorrection(true).padding()
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .autocapitalization(.none)
                        .disableAutocorrection(true).padding()
                        Text("Register").foregroundColor(Color.black).padding(.top, 10)
                    
                    PrimaryButton(title: "Login", action: {
                        signInViewModel.signIn(username: username, password: password)
                    })
                    .onChange(of: signInViewModel.canLogin) { newValue in
                        if newValue {
                            isSignedIn = true
                        }
                    }
                    Spacer()
                    
                    
                    
                }
                
            }
        }
    }
}

#Preview {
    NavigationStack {
        SignInPage(isSignedIn: .constant(false))
    }
}
