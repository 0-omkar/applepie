//
//  ViewController.swift
//  applepie
//
//  Created by SDC-USER on 18/08/25.
//

import UIKit
var listOfWords = ["apple", "banana", "cherry", "pineapple", "mango", "orange", "grape", "strawberry", "blueberry", "blackberry"]

let incorrectMovesAllowed = 7
var totalWins = 0
var totalLosses = 0
class ViewController: UIViewController {
    
    @IBOutlet var treeImageView: UIImageView!
    
    @IBOutlet var correctWordLabel: UILabel!
    
    @IBOutlet var letterButtons: [UIButton]!
    
    @IBOutlet var scoreLabel: UILabel!
    
    
    @IBAction func letterButtonPressed(_ sender: UIButton) {
        sender.isEnabled = false
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        newround()
    }
    var currentGame : Game!
    func newround(){
        let newWord = listOfWords.removeFirst()
        currentGame = Game(word:newWord, incorrectMovesRemaining: incorrectMovesAllowed)
    }
}
