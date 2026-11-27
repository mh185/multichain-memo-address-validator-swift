import XCTest
@testable import MultichainMemoAddressValidator

final class ValidatorTests: XCTestCase {
    func testEVMAddress() {
        let res = MultichainValidator.validate(chain: "ETH", address: "0x71C7656EC7ab88b098defB751B7401B5f6d8976F")
        XCTAssertTrue(res.addressValid)
        XCTAssertFalse(res.memoRequired)
        XCTAssertTrue(res.readyForSettlement)
    }

    func testXRPMemoRequirement() {
        let missing = MultichainValidator.validate(chain: "XRP", address: "rHb9CJAWyB4rj91VRWn96DkukG4bwdtyTh")
        XCTAssertTrue(missing.addressValid)
        XCTAssertTrue(missing.memoRequired)
        XCTAssertFalse(missing.readyForSettlement)

        let valid = MultichainValidator.validate(chain: "XRP", address: "rHb9CJAWyB4rj91VRWn96DkukG4bwdtyTh", memo: "1049281")
        XCTAssertTrue(valid.readyForSettlement)
    }
}
