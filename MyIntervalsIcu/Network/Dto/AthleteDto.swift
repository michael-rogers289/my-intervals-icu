//
//  Athlete.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/9/26.
//

import CodingKeysMacro
import Foundation

@CodingKeys(.all)
struct AthleteDto: Codable {
    let id: String
    let name: String
}
