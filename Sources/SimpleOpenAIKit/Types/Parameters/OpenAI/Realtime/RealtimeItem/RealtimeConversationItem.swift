//
//  RealtimeItem.swift
//  SimpleOpenAIKit
//
//  Created by snow on 7/14/26.
//

import Foundation
import SimpleCodableMacro

@CodableByConstant
public enum RealtimeConversationItem {
    case messages(RealtimeMessageConversationItem)
    case functionCall(RealtimeFunctionCallItem)
    case functionCallOutput(RealtimeFunctionCallOutputItem)
    case mcpApprovalRequest(RealtimeMcpApprovalRequestItem)
    case mcpApprovalResponse(RealtimeMcpApprovalResponseItem)
    case mcpListTool(RealtimeMcpListToolsItem)
    case mcpToolCall(RealtimeMcpToolCallItem)
}
