import AppIntents

extension AppEnum {
    /// Adds the cases named in `text` to `selected`, skipping any that are already there.
    ///
    /// Names can be separated by commas or new lines (Shortcuts puts each item of a list on its own line).
    /// Case, spaces and punctuation are ignored, so 'Self-Care', 'self care' and 'selfCare' are all the same.
    static func adding(_ text: String?, to selected: [Self]?) throws -> [Self] {
        try (text ?? "")
            .split { $0 == "," || $0.isNewline }
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
            .reduce(into: selected ?? []) { result, name in
                let match = caseDisplayRepresentations.first { _, representation in
                    representation.title.key.lettersOnly == name.lettersOnly
                }

                guard let match else {
                    throw StateOfMindIntentError.unknownName(name)
                }

                if !result.contains(match.key) {
                    result.append(match.key)
                }
            }
    }
}

private extension String {
    var lettersOnly: String {
        lowercased().filter(\.isLetter)
    }
}
