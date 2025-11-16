import SwiftUI

struct HomeView: View {
    let userName = "USER"
    var namespace: Namespace.ID
    
    @State private var appear = false
    @State private var showNearestHospital = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 22) {
                    
                    // -------------------------------------------------------
                    // MARK: Header
                    // -------------------------------------------------------
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Hi \(userName),")
                                .font(.mlTitle(28))
                                .opacity(appear ? 1 : 0)
                                .offset(y: appear ? 0 : 10)
                                .animation(.easeOut.delay(0.05), value: appear)
                            
                            Text("How are you feeling today?")
                                .font(.mlBody(16))
                                .foregroundColor(.secondary)
                                .opacity(appear ? 1 : 0)
                                .offset(y: appear ? 0 : 10)
                                .animation(.easeOut.delay(0.07), value: appear)
                        }
                        Spacer()
                        
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 48, height: 48)
                            .foregroundColor(.white)
                            .background(
                                Circle()
                                    .fill(Color.mlSoftBlue)
                                    .frame(width: 56, height: 56)
                            )
                            .matchedGeometryEffect(id: "avatar", in: namespace)
                            .shadow(color: Color.mlSoftBlue.opacity(0.6),
                                    radius: 8, x: 0, y: 4)
                            .opacity(appear ? 1 : 0)
                            .animation(.easeOut.delay(0.09), value: appear)
                    }
                    .padding(.horizontal)
                    
                    
                    // -------------------------------------------------------
                    // MARK: Quick Check Card
                    // -------------------------------------------------------
                    CardView {
                        VStack(spacing: 14) {
                            
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Quick Check")
                                        .font(.mlBody(14))
                                        .foregroundColor(.secondary)
                                    
                                    Text("Analyze symptoms in seconds")
                                        .font(.mlTitle(18))
                                }
                                Spacer()
                            }
                            
                            HStack(spacing: 12) {
                                NavigationLink(destination: SymptomCheckerView(namespace: namespace)) {
                                    VStack {
                                        Image(systemName: "stethoscope")
                                        Text("Check")
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.white.opacity(0.06))
                                    .cornerRadius(12)
                                }
                                
                                NavigationLink(destination: HistoryView()) {
                                    VStack {
                                        Image(systemName: "clock.fill")
                                        Text("History")
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.white.opacity(0.04))
                                    .cornerRadius(12)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : 20)
                    .animation(.easeOut.delay(0.12), value: appear)
                    
                    
                    // -------------------------------------------------------
                    // MARK: Daily Tip Card
                    // -------------------------------------------------------
                    CardView {
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Daily Tip")
                                    .font(.mlBody(14))
                                    .foregroundColor(.secondary)
                                
                                Text("Drink water regularly — small habits make a healthy life.")
                                    .font(.mlBody(16))
                            }
                            Spacer()
                            Image(systemName: "lightbulb.fill")
                                .font(.title)
                                .foregroundColor(.yellow)
                                .shadow(color: .yellow.opacity(0.5), radius: 5)
                        }
                    }
                    .padding(.horizontal)
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : 20)
                    .animation(.easeOut.delay(0.16), value: appear)
                    
                    
                    // -------------------------------------------------------
                    // MARK: Nearest Hospitals Button (FIXED)
                    // -------------------------------------------------------
                    AnimatedButton(
                        title: "Nearest Hospitals",
                        systemImage: "cross.case.fill"
                    ) {
                        showNearestHospital = true   // <-- DIRECTLY OPEN SHEET
                    }
                    .padding(.horizontal)
                    .opacity(appear ? 1 : 0)
                    .offset(y: appear ? 0 : 20)
                    .animation(.easeOut.delay(0.20), value: appear)
                    
                    Spacer(minLength: 50)
                }
                .padding(.vertical)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showNearestHospital) {
                NearestHospitalView()   // <-- Opens correctly
            }
            .onAppear {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.85)) {
                    appear = true
                }
            }
        }
    }
}
