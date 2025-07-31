import SwiftUI

struct InteractiveRatingView: View {
    var rating: Int
    var maxRating: Int = 5

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...maxRating, id: \.self) { number in
                Image(systemName: number <= rating ? "star.fill" : "star")
                    .foregroundColor(.yellow)
//                    .onTapGesture {
//                        rating = number
//                    }
            }
        }
    }
}

