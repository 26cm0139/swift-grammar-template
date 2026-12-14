// week04 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week04/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます


//STEP 1：名前と点数を、タプルでまとめる
let record = (name:"電子太郎",score: 82)
print(record.name)
print(record.score)

let record2 = (name:"",scor: 55)
print(record2.scor)

//STEP 2：形を決める（構造体を作る）
struct Student{
    var name: String
    var score: Int

}

//STEP 3：今日の着地点を打つ（1人分を作って、表示する）
let taro = Student(name:"電子太郎", score: 82)
print("\(taro.name)は\(taro.score)点です")
//STEP 4：何人分も作って、for で表示する
let students = [
    Student(name: "電子花子",score: 55),
    Student(name:"山田一郎",score: 91),
]
for student in students{
    print("\(student.name)は\(student.score)点です")
}
//練習1：穴は2つです。授業の科目名と時間数をまとめる形です
struct Subject {
    var title: String
    var hours: Int
}
let grammar = Subject(title:"Swift", hours: 120)
print(grammar.title)

//練習2：穴は4つです。買い物メモの品物と値段をまとめる形です
struct Item {
    var name: String
    var price: Int
}
let pen = Item(name: "ボールペン", price: 120)
print("\(pen.name)は \(pen.price) 円です")   // ボールペンは 120 円です


//練習3：1行目と最後の行だけ書いてあります。本の題名とページ数をまとめる形です。作る本の題名は「Swift入門」、ページ数は 320、名前は book にします
struct Book {
    var title: String
    var pages: Int
}
let book = (Book(title: "Swift入門", pages: 320))
print("\(book.title)は \(book.pages) ページです")   // Swift入門は 320 ページです



let scoreOf: [String: Int] = [
    "山田一郎": 91,
]
//describe(name:) の7行
func describe(name: String) -> String{
    guard let score = scoreOf[name]else{
        return "\(name)は名簿にありません"
    }
    return"\(name)は\(score)点です"
}
print(describe(name:"山田一郎"))
//Student の6行
struct Student2{
    var name: String
    var score: Int
}
let taro2 = Student2(name:"電子太郎", score: 82)
print("\(taro2.name)は\(taro2.score)点です")
//「名前と点数をまとめるクラス Card を作って、1人分を作り、表示する」


//STEP 1：var で作ると、あとから変えられる
var jiro = Student(name: "電子次郎", score: 58)
jiro.score = 72
print(jiro.score)

//taro.score = 90


//STEP 2：コピーして、片方だけ変える
let before = Student(name: "電子花子", score: 55)
var after = before
after.score = 75
print(before.score)
print(after.score)

//練習1：穴は2つです。飲み物の名前と値段をまとめる型です。値段を、150 円から 120 円に変えます
struct Drink {
    var name: String
    var price: Int
}
var tea = Drink(name: "お茶", price: 150)
tea.price = 120
print(tea.price)   // 120
//練習2：穴は3つです。練習1の Drink を使います。coffee をコピーして、名前だけを変えます

let coffee = Drink(name: "コーヒー", price: 200)
var iceCoffee = coffee
iceCoffee.name = "アイスコーヒー"
print(coffee.name)   // コーヒー
print(iceCoffee.name)   // アイスコーヒー

//STEP 3：クラスを作る

class Card1 {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}
//STEP 4：今日の着地点を打つ（1人分を作って、表示する）
let card1 = Card(name: "電子太郎", score: 82)
print("\(card.name)は \(card.score) 点です")

//STEP 5：コピーして、片方を変える（クラスのとき）
let sameCard = card
sameCard.score = 90
print(card.score)
//
//練習3：穴は3つです。教室の名前と席の数をまとめるクラスです
class Room {
    var name: String
    var seats: Int
    init(name: String, seats: Int) {
        self.name = name
        self.seats = seats
    }
}
let room = Room(name: "301教室", seats: 40)
let sameRoom = room
sameRoom.seats = 42
print(room.seats)   // 42
//
//練習4：1行目と最後の行だけ書いてあります。部活の名前と部員の数をまとめるクラスです。作る部活の名前は「軽音部」、部員の数は 12、名前は club にします。プロパティの名前は name と members です

class Club {
    var name: String
    var members: Int
    init(name: String, members: Int) {
        self.name = name
        self.members = members
    }
}
let club = Club(name: "軽音部", members: 12)
print("\(club.name)は \(club.members) 人です")   // 軽音部は 12 人です

class Card {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}
let card = Card(name: "電子太郎", score: 82)
print("\(card.name)は \(card.score) 点です")   // 電子太郎は 82 点です
