import SwiftUI
import CoreData

struct HistoryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \HealthRecord.date, ascending: false)],
        animation: .default)
    private var records: FetchedResults<HealthRecord>
    
    @State private var isSharePresented = false
    @State private var exportText: String = ""
    @State private var searchText: String = ""
    
    private var filteredRecords: [HealthRecord] {
        if searchText.isEmpty { return Array(records) }
        
        return records.filter { record in
            record.symptomText.lowercased().contains(searchText.lowercased()) ||
            record.predictedCondition.lowercased().contains(searchText.lowercased()) ||
            (record.advice?.lowercased().contains(searchText.lowercased()) ?? false)
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                
                // SEARCH BAR
                searchBar
                
                Group {
                    if filteredRecords.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "clock.arrow.circlepath")
                                .font(.largeTitle)
                                .foregroundColor(.secondary)
                            Text("No matching history")
                                .font(.title3)
                            Text("Try searching different keywords.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                    } else {
                        List {
                            ForEach(filteredRecords) { record in
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(record.symptomText)
                                        .font(.headline)
                                    
                                    Text("Possible: \(record.predictedCondition)")
                                        .font(.subheadline)
                                    
                                    if let advice = record.advice, !advice.isEmpty {
                                        Text(advice)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    Text(record.date, style: .date)
                                    + Text(" ")
                                    + Text(record.date, style: .time)
                                        .font(.caption2)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 6)
                            }
                            .onDelete(perform: deleteItems)
                        }
                    }
                }
            }
            .navigationTitle("Symptom History")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: clearAll) {
                        Text("Clear All")
                    }.disabled(filteredRecords.isEmpty)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        EditButton()
                        Button(action: exportRecords) {
                            Image(systemName: "square.and.arrow.up")
                        }.disabled(filteredRecords.isEmpty)
                    }
                }
            }
            .sheet(isPresented: $isSharePresented) {
                ActivityView(activityItems: [exportText])
            }
        }
    }
    
    // Custom Search Bar
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Search history…", text: $searchText)
                .textFieldStyle(PlainTextFieldStyle())
                .autocorrectionDisabled()
                .padding(.vertical, 8)
        }
        .padding(.horizontal)
        .background(.ultraThinMaterial)
        .cornerRadius(12)
        .padding(.horizontal)
        .padding(.top, 8)
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 3)
        .animation(.easeInOut, value: searchText)
    }
    
    private func deleteItems(at offsets: IndexSet) {
        offsets.map { filteredRecords[$0] }.forEach(viewContext.delete)
        saveContext()
    }
    
    private func clearAll() {
        for r in records { viewContext.delete(r) }
        saveContext()
    }
    
    private func exportRecords() {
        var lines: [String] = []
        for r in filteredRecords {
            let dateStr = DateFormatter.localizedString(from: r.date, dateStyle: .short, timeStyle: .short)
            let advice = r.advice ?? ""
            lines.append("Date: \(dateStr)\nSymptoms: \(r.symptomText)\nCondition: \(r.predictedCondition)\nAdvice: \(advice)\n---\n")
        }
        exportText = lines.joined(separator: "\n")
        isSharePresented = true
    }
    
    private func saveContext() {
        try? viewContext.save()
    }
}

struct ActivityView: UIViewControllerRepresentable {
    let activityItems: [Any]
    let applicationActivities: [UIActivity]? = nil
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
    }
    func updateUIViewController(_ vc: UIActivityViewController, context: Context) {}
}
