//
//  ScoreTracker_Bugs_Tests.swift
//  ScoreTracker(Bugs)Tests
//
//  Created by Arturo Martinez on 5/22/26.
//

import XCTest
@testable import ScoreTracker_Bugs_

final class ScoreTracker_Bugs_Tests: XCTestCase {
    
    private var sut: ScoreManager!

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        try super.setUpWithError()
        sut = ScoreManager()
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        sut = nil
        try super.tearDownWithError()
    }

    func test_StudentWithACorrectAverage() throws {
        let average: Double = 80
        sut.addStudent(StudentModel(name: "Edward", scores: [80,80,80]))
        
        XCTAssertEqual(sut.students.first?.average, average)
    }
    
    func test_TopStudentWithoutStudentsIsNil() throws {
        XCTAssertNil(sut.topStudent())
    }
    
    func test_StudentWithAnAverageLessThanSixtyWillNotPass() throws {
        
        let student = StudentModel(name: "Richard", scores: [40,40])
        
        XCTAssertFalse(student.isPassing)
        
    }
    
    func test_StudentWithALetter() throws {
        let letterGrade = "A"
        let student = StudentModel(name: "Veronica", scores: [90,90,90])
        
        XCTAssertEqual(student.letterGrade, letterGrade)
    }
    
    func test_StudentWithBLetter() throws {
        let letterGrade = "B"
        let student = StudentModel(name: "Veronica", scores: [80,80,80])
        
        XCTAssertEqual(student.letterGrade, letterGrade)
    }
    
    func test_StudentWithCLetter() throws {
        let letterGrade = "C"
        let student = StudentModel(name: "Veronica", scores: [70,70,70])
        
        XCTAssertEqual(student.letterGrade, letterGrade)
    }
    
    func test_StudentWithDLetter() throws {
        let letterGrade = "D"
        let student = StudentModel(name: "Veronica", scores: [60,60,60])
        
        XCTAssertEqual(student.letterGrade, letterGrade)
    }
    
    func test_StudentWithFLetter() throws {
        let letterGrade = "F"
        let student = StudentModel(name: "Veronica", scores: [50,50,50])
        
        XCTAssertEqual(student.letterGrade, letterGrade)
    }

}
