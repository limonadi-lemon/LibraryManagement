//
//  main.swift
//  sp cuoi khoa
//
//  Created by thuhuong2025 on 21/3/26.
//

import Foundation
import Foundation
struct books{
    let ID:UUID
    var bookName:String
   
    var quantity:Int
    init(bookName:String,quantity:Int){
        self.ID = UUID()
        self.bookName = bookName
   
        self.quantity = quantity
    }
}
class manageBook{
    private var items:[books]=[]
    
    func addBook(_Book:books){
        if let index = items.firstIndex(where:{$0.bookName == _Book.bookName}){
            items[index].quantity += _Book.quantity
            
        } else{
            items.append(_Book)
        }
        
        
    
    }
   
    func decreaseQuantite(_Books:books){
        guard let index = items.firstIndex(where:{$0.bookName == _Books.bookName})else{
            print("No book found")
            return
        }
        items[index].quantity -= _Books.quantity
        print("Đã giảm số lượng sách.")
        
        if items[index].quantity <= 0{
            items.remove(at: index)
            print("🗑️ Số lượng đã hết, sách đã được xóa khỏi danh sách.")
        }
    }
    func removeABook(id:UUID){
        items.removeAll(where: {$0.ID == id})
        
    }
    func removeAllBooks(){
        items.removeAll()
    }
    
    
    func showText(){
        if items.isEmpty{
            print("No book")
            return
        }
        for item in items{
    
            print("""
                  name: \(item.bookName)
                  ID: \(item.ID)
                  quantity: \(item.quantity)
                  """)
        }
    }
    


}

let library = manageBook()
var shouldExit = false

print("--- 📚 HỆ THỐNG QUẢN LÝ THƯ VIỆN 📚 ---")

while !shouldExit {
    print("""
    \n---------------------------
    1. Thêm sách mới/ Gia tăng số lượng sách
    2. Xem danh sách sách
    3. Giảm số lượng sách
    4. Xóa sách hoàn toàn
    5. Thoát
    ---------------------------
    Lựa chọn của bạn:
    """, terminator: " ")

    if let choice = readLine() {
        switch choice {
       
        case "1":
                    var continueAdding = true
                    
                    repeat {
                        print("\n--- THÊM SÁCH MỚI ---")
                        print("📝 Nhập tên sách:")
                        let name = readLine() ?? ""
                        
                        print("📦 Nhập số lượng:")
                        let q = Int(readLine() ?? "1") ?? 1
                        
                        let newBook = books(bookName: name, quantity: q)
                        library.addBook(_Book: newBook)
                        print("✅ Đã cập nhật kho sách.")
                        
                        print("\n❓ Bạn có muốn thêm sách nữa không? (Có -> bấm 1 / Không -> bấm phím bất kỳ):", terminator: " ")
                        let answer = readLine() ?? ""
                        if answer != "1" {
                            continueAdding = false
                        }
                    } while continueAdding
        case "2":
            print("\n--- 📖 KHO SÁCH HIỆN TẠI ---")
            library.showText()
        case "3":
            print("📝 Nhập tên sách:")
            let name = readLine() ?? ""
          
            print("📦 Nhập số lượng:")
            let q = Int(readLine() ?? "1") ?? 1
            
            let decreaseBook = books(bookName: name, quantity: q)
            library.decreaseQuantite(_Books: decreaseBook)
            print("✅ Đã cập nhật kho sách.")

        case "4":
            library.removeAllBooks()
            
            print("Đã xóa hết sách")
            

        case "5":
            print("👋 Au revoir ! Cảm ơn bạn đã sử dụng.")
            shouldExit = true

        default:
            print("⚠️ Lựa chọn không hợp lệ.")
        }
    }
}
