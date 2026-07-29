import SwiftUI

struct ChecklistItem: Identifiable, Hashable {
    let id: String
    let name: String
}

struct ChecklistSection: Identifiable {
    let id: String
    let title: String
    let symbol: String
    let items: [ChecklistItem]
}

enum ChecklistData {
    static let sections: [ChecklistSection] = [
        ChecklistSection(id: "water", title: "水・食料", symbol: "drop.fill", items: [
            ChecklistItem(id: "water.bottle", name: "飲料水（1人1日3L×3日分）"),
            ChecklistItem(id: "water.food", name: "非常食（3日分）"),
            ChecklistItem(id: "water.stove", name: "カセットコンロ・ボンベ"),
        ]),
        ChecklistSection(id: "docs", title: "書類・お金", symbol: "doc.text.fill", items: [
            ChecklistItem(id: "docs.cash", name: "現金（小銭多め）"),
            ChecklistItem(id: "docs.idcopy", name: "身分証・保険証のコピー"),
            ChecklistItem(id: "docs.bank", name: "通帳・カードの控え"),
            ChecklistItem(id: "docs.medicine", name: "お薬手帳（コピー可）"),
        ]),
        ChecklistSection(id: "hygiene", title: "衛生", symbol: "cross.case.fill", items: [
            ChecklistItem(id: "hygiene.toilet", name: "簡易トイレ"),
            ChecklistItem(id: "hygiene.wet", name: "ウェットティッシュ"),
            ChecklistItem(id: "hygiene.mask", name: "マスク"),
            ChecklistItem(id: "hygiene.drug", name: "常備薬"),
            ChecklistItem(id: "hygiene.sanitary", name: "生理用品"),
        ]),
        ChecklistSection(id: "power", title: "電源・通信", symbol: "bolt.fill", items: [
            ChecklistItem(id: "power.battery", name: "モバイルバッテリー"),
            ChecklistItem(id: "power.cable", name: "充電ケーブル"),
            ChecklistItem(id: "power.cell", name: "乾電池"),
            ChecklistItem(id: "power.radio", name: "携帯ラジオ"),
            ChecklistItem(id: "power.light", name: "懐中電灯"),
        ]),
        ChecklistSection(id: "misc", title: "その他", symbol: "bag.fill", items: [
            ChecklistItem(id: "misc.gloves", name: "軍手"),
            ChecklistItem(id: "misc.whistle", name: "ホイッスル"),
            ChecklistItem(id: "misc.warm", name: "防寒具・雨具"),
            ChecklistItem(id: "misc.glasses", name: "予備のメガネ・コンタクト"),
        ]),
    ]

    static let allItemCount = sections.reduce(0) { $0 + $1.items.count }
}

struct ContentView: View {
    @AppStorage("checkedItems") private var checkedItemsData = ""

    private var checkedItems: Set<String> {
        Set(checkedItemsData.split(separator: ",").map(String.init))
    }

    private func setChecked(_ id: String, _ isOn: Bool) {
        var set = checkedItems
        if isOn { set.insert(id) } else { set.remove(id) }
        checkedItemsData = set.sorted().joined(separator: ",")
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ProgressView(value: Double(checkedItems.count),
                                 total: Double(ChecklistData.allItemCount)) {
                        Text("準備できた: \(checkedItems.count) / \(ChecklistData.allItemCount)")
                            .font(.headline)
                    }
                    .padding(.vertical, 4)
                }

                ForEach(ChecklistData.sections) { section in
                    Section {
                        ForEach(section.items) { item in
                            Toggle(isOn: Binding(
                                get: { checkedItems.contains(item.id) },
                                set: { setChecked(item.id, $0) }
                            )) {
                                Text(item.name)
                            }
                            .toggleStyle(CheckboxToggleStyle())
                        }
                    } header: {
                        Label(section.title, systemImage: section.symbol)
                    }
                }

                Section {
                    Button("すべてリセット", role: .destructive) {
                        checkedItemsData = ""
                    }
                } footer: {
                    Text("防災チェック 1.0.0 — AltStore PAL 配布検証ビルド")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 8)
                }
            }
            .navigationTitle("防災チェック")
        }
    }
}

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack {
                Image(systemName: configuration.isOn ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(configuration.isOn ? Color.green : Color.secondary)
                    .imageScale(.large)
                configuration.label
                    .foregroundStyle(.primary)
                Spacer()
            }
        }
        .buttonStyle(.plain)
    }
}
