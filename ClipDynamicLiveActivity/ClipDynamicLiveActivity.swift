// ClipDynamicLiveActivity.swift
// ClipDynamic — Dynamic Island UI
// iOS 18.0, ActivityKit

import ActivityKit
import WidgetKit
import SwiftUI

// MARK: - Attributes
struct ClipDynamicAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var previewText: String
        var itemCount: Int
    }
}

// MARK: - Widget
struct ClipDynamicLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ClipDynamicAttributes.self) { context in
            // Lock screen banner — không dùng nhưng bắt buộc có
            HStack {
                Image(systemName: "doc.on.clipboard")
                Text(context.state.previewText)
                    .lineLimit(1)
                Spacer()
                Text("\(context.state.itemCount)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded — hiện khi hold
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "doc.on.clipboard")
                        .font(.title2)
                        .foregroundStyle(.blue)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.itemCount) items")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text(context.state.previewText)
                        .font(.body)
                        .lineLimit(3)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }
            } compactLeading: {
                Image(systemName: "doc.on.clipboard")
                    .foregroundStyle(.blue)
            } compactTrailing: {
                Text("\(context.state.itemCount)")
                    .font(.caption2)
            } minimal: {
                Image(systemName: "doc.on.clipboard")
            }
        }
    }
}