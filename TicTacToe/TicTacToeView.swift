//
//  TicTacToeView.swift
//  TicTacToe
//
//  WHAT THIS GAME DOES NOW
//  Tic-Tac-Toe is a game for two players who share one laptop.
//  X always goes first.
//  Click a square to put your mark there. Then it is the other player's turn.
//  The board is a list of nine strings, one for each square.
//
//  WHAT IT DOES NOT DO YET
//  A player can click a square that is already taken, and the mark changes.
//  The game does not notice three in a row, so nobody ever wins.
//  The game does not notice a full board.
//  There is no button to start a new game.
//  There is no computer player.
//

import SwiftUI

// The game itself: what it remembers, what it shows on the screen,
// and what it does when you click a square.
struct TicTacToeView: View {

    // MARK: - Stored properties

    // Each @State variable is something the game remembers.
    // When one of them changes, the screen updates by itself.

    // The nine squares of the board. Each square's index in the list is:
    //
    //      0 | 1 | 2
    //     ---+---+---
    //      3 | 4 | 5
    //     ---+---+---
    //      6 | 7 | 8
    //
    // An empty string, "", means nobody has played on that square yet.
    // TRY: Put "X" in one of the empty strings. Which square will it be in?
    @State var board: [String] = ["", "", "", "", "", "", "", "", ""]

    // Whose turn it is: "X" or "O".
    // TRY: Let O go first instead.
    @State var currentPlayer: String = "X"

    // A message that tells the players what to do, or what just happened.
    @State var message: String = "Click a square to put your mark there."

    // The three columns of the board, used by the code that draws the board.
    // You do not need to change this.
    let columns: [GridItem] = [GridItem(), GridItem(), GridItem()]

    // MARK: - Computed properties

    // The colour for the player whose turn it is: blue for X, orange for O.
    var currentPlayerColor: Color {
        if currentPlayer == "X" {
            return Color.blue
        } else {
            return Color.orange
        }
    }

    var body: some View {
        VStack(spacing: 24) {

            // The title.
            Text("Tic-Tac-Toe")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))

            // Whose turn it is.
            Text("\(currentPlayer)'s turn")
                .font(.system(.title, design: .rounded, weight: .bold))
                .foregroundStyle(Color.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 10)
                .background(Capsule().fill(currentPlayerColor))

            // The board.
            // You do not need to change this. It draws the nine squares, and
            // when a square is clicked, it calls play(at:) with that square's index.
            // When the board changes, a new mark grows to its full size with a small bounce.
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<board.count, id: \.self) { index in
                    SquareView(mark: board[index])
                        .onTapGesture {
                            play(at: index)
                        }
                }
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 26)
                    .fill(Color.indigo.opacity(0.2))
            )
            .frame(maxWidth: 400)
            .animation(.spring(duration: 0.35, bounce: 0.5), value: board)

            // The message for the players.
            Text(message)
                .font(.system(.headline, design: .rounded))
                .foregroundStyle(Color.secondary)
                .multilineTextAlignment(.center)

            // More of the game can show here, under the message.

            // The Spacer takes up the room that is left over, at the bottom of the window.
            Spacer()
        }
        .padding(24)
        // How big the game's window is on the Mac. It can be made taller or wider.
        .frame(minWidth: 480, minHeight: 760)
        .background(
            // TRY: Change the background colours. Keep the opacity low so the board is easy to see.
            LinearGradient(
                colors: [Color.mint.opacity(0.2), Color.indigo.opacity(0.25)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    // MARK: - Functions

    // Runs when a player clicks a square.
    // index is the square's index in the board list, from 0 to 8.
    // Runs when a player clicks a square.
    // index is the square's index in the board list, from 0 to 8.
    func play(at index: Int) {
        
        if board[index] == "" {
            board[index] = currentPlayer
            switchPlayer()
            message = "Click a square to put your mark there."
        } else {
            
            message = "That square is taken. Click an empty square."
        }
    }
    // Passes the turn to the other player.
    func switchPlayer() {
        if currentPlayer == "X" {
            currentPlayer = "O"
        } else {
            currentPlayer = "X"
        }
    }
}

#Preview {
    TicTacToeView()
}
