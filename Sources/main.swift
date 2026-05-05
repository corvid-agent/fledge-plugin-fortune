import Foundation

// MARK: - Fortune Model

struct Fortune {
    let text: String
    let author: String?
    let category: String
}

// MARK: - Fortune Database

let fortunes: [Fortune] = [
    // ── wisdom (classic fortune cookie style) ──────────────────────────
    Fortune(text: "A journey of a thousand miles begins with a single step.", author: "Lao Tzu", category: "wisdom"),
    Fortune(text: "The best time to plant a tree was twenty years ago. The second best time is now.", author: nil, category: "wisdom"),
    Fortune(text: "Do not wait to strike till the iron is hot, but make it hot by striking.", author: "William Butler Yeats", category: "wisdom"),
    Fortune(text: "The only way to do great work is to love what you do.", author: "Steve Jobs", category: "wisdom"),
    Fortune(text: "Knowing is not enough; we must apply. Willing is not enough; we must do.", author: "Johann Wolfgang von Goethe", category: "wisdom"),
    Fortune(text: "In the middle of difficulty lies opportunity.", author: "Albert Einstein", category: "wisdom"),
    Fortune(text: "Simplicity is the ultimate sophistication.", author: "Leonardo da Vinci", category: "wisdom"),
    Fortune(text: "It is not that I'm so smart. But I stay with the questions much longer.", author: "Albert Einstein", category: "wisdom"),
    Fortune(text: "The impediment to action advances action. What stands in the way becomes the way.", author: "Marcus Aurelius", category: "wisdom"),
    Fortune(text: "Well done is better than well said.", author: "Benjamin Franklin", category: "wisdom"),

    // ── tech (real quotes from tech luminaries) ────────────────────────
    Fortune(text: "Premature optimization is the root of all evil.", author: "Donald Knuth", category: "tech"),
    Fortune(text: "The most dangerous phrase in the language is \"we've always done it this way.\"", author: "Grace Hopper", category: "tech"),
    Fortune(text: "Simplicity is prerequisite for reliability.", author: "Edsger W. Dijkstra", category: "tech"),
    Fortune(text: "One of my most productive days was throwing away 1,000 lines of code.", author: "Ken Thompson", category: "tech"),
    Fortune(text: "Talk is cheap. Show me the code.", author: "Linus Torvalds", category: "tech"),
    Fortune(text: "Any fool can write code that a computer can understand. Good programmers write code that humans can understand.", author: "Martin Fowler", category: "tech"),
    Fortune(text: "First, solve the problem. Then, write the code.", author: "John Johnson", category: "tech"),
    Fortune(text: "The computer was born to solve problems that did not exist before.", author: "Bill Gates", category: "tech"),
    Fortune(text: "Programs must be written for people to read, and only incidentally for machines to execute.", author: "Hal Abelson", category: "tech"),
    Fortune(text: "The function of good software is to make the complex appear to be simple.", author: "Grady Booch", category: "tech"),
    Fortune(text: "If debugging is the process of removing bugs, then programming must be the process of putting them in.", author: "Edsger W. Dijkstra", category: "tech"),
    Fortune(text: "Measuring programming progress by lines of code is like measuring aircraft building progress by weight.", author: "Bill Gates", category: "tech"),
    Fortune(text: "It's harder to read code than to write it.", author: "Joel Spolsky", category: "tech"),
    Fortune(text: "The best way to predict the future is to invent it.", author: "Alan Kay", category: "tech"),

    // ── zen (programming philosophy) ───────────────────────────────────
    Fortune(text: "Explicit is better than implicit.", author: nil, category: "zen"),
    Fortune(text: "Simple is better than complex. Complex is better than complicated.", author: nil, category: "zen"),
    Fortune(text: "Make it work, make it right, make it fast.", author: "Kent Beck", category: "zen"),
    Fortune(text: "Readability counts.", author: nil, category: "zen"),
    Fortune(text: "Errors should never pass silently, unless explicitly silenced.", author: nil, category: "zen"),
    Fortune(text: "In the face of ambiguity, refuse the temptation to guess.", author: nil, category: "zen"),
    Fortune(text: "There should be one — and preferably only one — obvious way to do it.", author: nil, category: "zen"),
    Fortune(text: "Now is better than never, but never is often better than right now.", author: nil, category: "zen"),
    Fortune(text: "If the implementation is hard to explain, it's a bad idea.", author: nil, category: "zen"),
    Fortune(text: "Namespaces are one honking great idea — let's do more of those.", author: nil, category: "zen"),
    Fortune(text: "Delete code before you write code.", author: nil, category: "zen"),
    Fortune(text: "A good API is not just easy to use but hard to misuse.", author: nil, category: "zen"),

    // ── humor (funny tech one-liners) ──────────────────────────────────
    Fortune(text: "There are only two hard things in computer science: cache invalidation, naming things, and off-by-one errors.", author: nil, category: "humor"),
    Fortune(text: "A SQL query walks into a bar, sees two tables, and asks: \"Can I join you?\"", author: nil, category: "humor"),
    Fortune(text: "!false — it's funny because it's true.", author: nil, category: "humor"),
    Fortune(text: "A programmer's wife tells him: \"Go to the store and buy a loaf of bread. If they have eggs, buy a dozen.\" He comes home with 12 loaves.", author: nil, category: "humor"),
    Fortune(text: "Why do programmers prefer dark mode? Because light attracts bugs.", author: nil, category: "humor"),
    Fortune(text: "It works on my machine. Then we'll ship your machine.", author: nil, category: "humor"),
    Fortune(text: "99 little bugs in the code, 99 little bugs. Take one down, patch it around — 127 little bugs in the code.", author: nil, category: "humor"),
    Fortune(text: "The best thing about a boolean is that even if you're wrong, you're only off by a bit.", author: nil, category: "humor"),
    Fortune(text: "There are 10 types of people in the world: those who understand binary and those who don't.", author: nil, category: "humor"),
    Fortune(text: "Algorithm: a word used by programmers when they don't want to explain what they did.", author: nil, category: "humor"),
]

// MARK: - Formatting

func wrapText(_ text: String, maxWidth: Int) -> [String] {
    var lines: [String] = []
    var currentLine = ""
    let words = text.split(separator: " ", omittingEmptySubsequences: true)

    for word in words {
        let candidate = currentLine.isEmpty ? String(word) : currentLine + " " + String(word)
        if candidate.count <= maxWidth {
            currentLine = candidate
        } else {
            if !currentLine.isEmpty {
                lines.append(currentLine)
            }
            currentLine = String(word)
        }
    }
    if !currentLine.isEmpty {
        lines.append(currentLine)
    }
    return lines
}

func printFortune(_ fortune: Fortune) {
    let maxContentWidth = 50
    let quoteText = "\"\(fortune.text)\""
    let wrappedQuote = wrapText(quoteText, maxWidth: maxContentWidth)

    var attribution: String? = nil
    if let author = fortune.author {
        attribution = "— \(author)"
    }

    // Determine the box inner width: max of all lines
    var allLines = wrappedQuote
    if let attr = attribution {
        allLines.append(attr)
    }
    let innerWidth = max(allLines.map { $0.count }.max() ?? 0, 20)

    // Top border
    let topBorder = "┌─" + String(repeating: "─", count: innerWidth) + "─┐"
    // Bottom border
    let bottomBorder = "└─" + String(repeating: "─", count: innerWidth) + "─┘"

    print(topBorder)
    for line in wrappedQuote {
        let padding = innerWidth - line.count
        print("│ " + line + String(repeating: " ", count: padding) + " │")
    }
    if let attr = attribution {
        // Right-align the attribution
        let padding = innerWidth - attr.count
        if padding >= 0 {
            print("│ " + String(repeating: " ", count: padding) + attr + " │")
        } else {
            // Attribution is longer than innerWidth — shouldn't happen but handle it
            print("│ " + attr + " │")
        }
    }
    print(bottomBorder)
    print("  [\(fortune.category)]")
}

// MARK: - Commands

func showRandom(category: String? = nil) {
    let pool: [Fortune]
    if let cat = category?.lowercased() {
        pool = fortunes.filter { $0.category == cat }
        if pool.isEmpty {
            print("Error: unknown category \"\(cat)\"")
            print("Run 'fledge fortune categories' to see available categories.")
            return
        }
    } else {
        pool = fortunes
    }

    var rng = SystemRandomNumberGenerator()
    let index = Int.random(in: 0..<pool.count, using: &rng)
    printFortune(pool[index])
}

func showCategories() {
    let grouped = Dictionary(grouping: fortunes, by: { $0.category })
    let sorted = grouped.sorted { $0.key < $1.key }

    print("Available fortune categories:\n")
    for (category, items) in sorted {
        print("  \(category)  (\(items.count) fortunes)")
    }
    print("\nUsage: fledge fortune random --category <CATEGORY>")
}

func showZen() {
    let zenFortunes = fortunes.filter { $0.category == "zen" }
    var rng = SystemRandomNumberGenerator()
    let index = Int.random(in: 0..<zenFortunes.count, using: &rng)
    printFortune(zenFortunes[index])
}

func showHelp() {
    print("""
    fledge-plugin-fortune — Random fortune cookies, tech wisdom, and inspirational quotes

    USAGE:
        fledge fortune <command> [options]

    COMMANDS:
        random              Show a random fortune (default)
        categories          List available fortune categories
        zen                 Show a programming zen/wisdom quote
        --help, -h          Show this help message

    OPTIONS:
        --category <NAME>   Filter random fortunes by category

    EXAMPLES:
        fledge fortune
        fledge fortune random
        fledge fortune random --category tech
        fledge fortune zen
        fledge fortune categories
    """)
}

// MARK: - Argument Parsing

let args = Array(CommandLine.arguments.dropFirst()) // drop the binary name

if args.isEmpty {
    showRandom()
} else {
    switch args[0] {
    case "random":
        var category: String? = nil
        if args.count >= 3, args[1] == "--category" {
            category = args[2]
        }
        showRandom(category: category)
    case "categories":
        showCategories()
    case "zen":
        showZen()
    case "--help", "-h":
        showHelp()
    default:
        print("Unknown command: \(args[0])")
        print("Run with --help for usage information.")
    }
}
