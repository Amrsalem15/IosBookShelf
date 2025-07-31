import SwiftUI
import SwiftData

struct BookCard: View {
    @Environment(\.modelContext) private var modelContext
    var book: Book
    var imageWidth: CGFloat?
    var imageHeight: CGFloat?
    var action: () -> Void = {}
    var hasDeleteButton: Bool = false
    var isFinished: Bool = false
    @Query var finishedBooks: [LocalFinishedBooks]
    @Query var wishLists: [LocalWishListBooks]
    var body: some View {
        
        VStack {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: URL(string: book.volumeInfo.imageLinks?.thumbnail!.replacingOccurrences(of: "http://", with: "https://") ?? "")) { phase in
                    switch phase {
                    case .empty:
                        Color.gray.frame(width: imageWidth ?? 150, height: imageHeight ?? 180)
                            .cornerRadius(12)
                    case .success(let image):
                        image
                            .resizable()
                            .frame(width: imageWidth ?? 150, height: imageHeight ?? 180)
                            .cornerRadius(12)
                            .shadow(radius: 5)
                    case .failure:
                        Image(systemName: "photo")
                            .resizable()
                            .frame(width: imageWidth ?? 150, height: imageHeight ?? 180)
                            .cornerRadius(12)
                    @unknown default:
                        EmptyView()
                    }
                }
                if hasDeleteButton {
                    Button(action: {
                        do {
                            if isFinished {
                                let titleToMatch = book.volumeInfo.title

                                let descriptor = FetchDescriptor<LocalFinishedBooks>(
                                    predicate: #Predicate { ($0.title ?? "") == titleToMatch }
                                )

                                let finishedBooks = try modelContext.fetch(descriptor)
                                for finishedBook in finishedBooks {
                                    modelContext.delete(finishedBook)
                                }
                            } else {
                                let titleToMatch = book.volumeInfo.title

                                let descriptor = FetchDescriptor<LocalWishListBooks>(
                                    predicate: #Predicate { ($0.title ?? "") == titleToMatch }
                                )
                                let wishListBooks = try modelContext.fetch(descriptor)
                                for wishBook in wishListBooks {
                                    modelContext.delete(wishBook)
                                }
                            }
                            try modelContext.save()
                        } catch {
                            print("Failed to delete book: \(error)")
                        }
                    }) {
                        Image(systemName: "trash")
                            .resizable()
                            .foregroundColor(.blue)
                            .shadow(radius: 5)
                            .frame(width: 30, height: 30)
                            .padding(6)
                    }
                    .padding(6)

                    .padding(6)
                }
              
            }
            
            Text(book.volumeInfo.title)
                .font(.headline)
                .frame(maxWidth: 180, alignment: .center)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
                .multilineTextAlignment(.center)
            
            Text(book.volumeInfo.authors?.first ?? "Unknown Author")
                .font(.subheadline)
                .foregroundColor(.gray)
                .lineLimit(2)
        }
        .padding(4)
        .contentShape(Rectangle())
    }
}

#Preview {
    BookCard(
        book: Book(id: "", volumeInfo: VolumeInfo(title: "The Hobbit", authors: ["J.R.R. Tolkien"], imageLinks: ImageLinks(thumbnail: "https://books.google.com/books/content?id=EvqJCGeqKhsC&printsec=frontcover&img=1&zoom=1&source=gbs_api")
                                                 ,averageRating: 0,description: "A fantasy novel", categories: ["Fantasy"])),
        
    )
}
