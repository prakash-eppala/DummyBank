import XCTest

final class LoginFlowUITests: XCTestCase {
    @MainActor
    func testLoginShowsTabsAndLogoutReturnsToLogin() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()

        let username = app.textFields["login.username"]
        XCTAssertTrue(username.waitForExistence(timeout: 5))
        XCTAssertFalse(app.tabBars.firstMatch.exists)

        username.tap()
        username.typeText("testuser")
        let password = app.secureTextFields["login.password"]
        password.tap()
        password.typeText("Password123\n")

        let profileTab = app.tabBars.buttons["Profile"]
        XCTAssertTrue(profileTab.waitForExistence(timeout: 5))
        profileTab.tap()
        XCTAssertTrue(profileTab.isSelected)

        app.buttons["Log Out"].tap()
        XCTAssertTrue(username.waitForExistence(timeout: 5))
    }
}
