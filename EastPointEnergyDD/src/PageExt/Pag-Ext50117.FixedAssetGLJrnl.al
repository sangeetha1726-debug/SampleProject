// pageextension 50117 "FixedAssetG/LJrnl" extends "Fixed Asset G/L Journal"
// {
//     actions
//     {
//         addafter("&Line")
//         {

//             group("Request Approval")
//             {

//                 action("Approve")
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Approve';
//                     Image = Approve;
//                     ToolTip = 'Executes the Approval action';

//                     trigger OnAction()
//                     begin
//                         ApprovalsMgmtStd.ApproveRecordApprovalRequest(Rec.RecordId);
//                     end;
//                 }
//                 action("Send Approval")
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Send Approval';
//                     Image = SendApprovalRequest;
//                     Enabled = EditabilityG;
//                     ToolTip = 'Executes sending the request for Approval';

//                     trigger OnAction()
//                     var
//                         PRLineL: Record "DD Purchase Requisition Line";
//                     begin
//                         Rec.TestField(Status, Rec.Status::Open);
//                         Rec.TestField("Location Code");
//                         Rec.TestField("Converted to PO", false);
//                         Rec.TestField("Converted to PQ", false);
//                         Rec.TestField("Converted to TO", false);
//                         PRLineL.Reset();
//                         PRLineL.SetRange("PR No.", Rec."No.");
//                         if PRLineL.FindSet() then
//                             repeat
//                                 PRLineL.TestField("Location Code");
//                                 PRLineL.TestField(Quantity);
//                             until PRLineL.Next() = 0;
//                         if ApprovalsMgmtExt.CheckPRWorkflowEnabled(Rec) then ApprovalsMgmtExt.OnSendPRforApproval(Rec);
//                     end;
//                 }
//                 action("Cancel Approval")
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Cancel Approval';
//                     Image = CancelApprovalRequest;
//                     ToolTip = 'Executes cancelling the request for Approval';

//                     trigger OnAction()
//                     begin
//                         Rec.TestField(Status, Rec.Status::"Pending Approval");
//                         ApprovalsMgmtExt.OnCancelPRforApproval(Rec);
//                         Rec.Cancelled := true;
//                         Rec.Modify();
//                     end;
//                 }

//             }
//         }
//     }

//     //         group("Request Approval")
//     //         {
//     //             Caption = 'Request Approval';
//     //             group(SendApprovalRequest)
//     //             {
//     //                 Caption = 'Send Approval Request';
//     //                 Image = SendApprovalRequest;
//     //                 action(SendApprovalRequestJournalBatch)
//     //                 {
//     //                     ApplicationArea = Basic, Suite;
//     //                     Caption = 'Journal Batch';
//     //                     Enabled = not OpenApprovalEntriesOnBatchOrAnyJnlLineExist and CanRequestFlowApprovalForBatchAndAllLines and EnabledGenJnlBatchWorkflowsExist;
//     //                     Image = SendApprovalRequest;
//     //                     ToolTip = 'Send all journal lines for approval, also those that you may not see because of filters.';

//     //                     trigger OnAction()
//     //                     var
//     //                         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     //                     begin
//     //                         ApprovalsMgmt.TrySendJournalBatchApprovalRequest(Rec);
//     //                         SetControlAppearanceFromBatch();
//     //                         SetControlAppearance1();
//     //                     end;
//     //                 }
//     //                 action(SendApprovalRequestJournalLine)
//     //                 {
//     //                     ApplicationArea = Basic, Suite;
//     //                     Caption = 'Selected Journal Lines';
//     //                     Enabled = not OpenApprovalEntriesOnBatchOrCurrJnlLineExist and CanRequestFlowApprovalForBatchAndCurrentLine and EnabledGenJnlLineWorkflowsExist;
//     //                     Image = SendApprovalRequest;
//     //                     ToolTip = 'Send selected journal lines for approval.';

//     //                     trigger OnAction()
//     //                     var
//     //                         [SecurityFiltering(SecurityFilter::Filtered)]
//     //                         GenJournalLine: Record "Gen. Journal Line";
//     //                         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     //                     begin
//     //                         GetCurrentlySelectedLines(GenJournalLine);
//     //                         ApprovalsMgmt.SendJournalLinesApprovalRequests(GenJournalLine);
//     //                         SetControlAppearanceFromBatch();
//     //                     end;
//     //                 }
//     //             }
//     //             group(CancelApprovalRequest)
//     //             {
//     //                 Caption = 'Cancel Approval Request';
//     //                 Image = Cancel;
//     //                 action(CancelApprovalRequestJournalBatch)
//     //                 {
//     //                     ApplicationArea = Basic, Suite;
//     //                     Caption = 'Journal Batch';
//     //                     Enabled = CanCancelApprovalForJnlBatch or CanCancelFlowApprovalForBatch;
//     //                     Image = CancelApprovalRequest;
//     //                     ToolTip = 'Cancel sending all journal lines for approval, also those that you may not see because of filters.';

//     //                     trigger OnAction()
//     //                     var
//     //                         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     //                     begin
//     //                         ApprovalsMgmt.TryCancelJournalBatchApprovalRequest(Rec);
//     //                         SetControlAppearance();
//     //                         SetControlAppearanceFromBatch();
//     //                     end;
//     //                 }
//     //                 action(CancelApprovalRequestJournalLine)
//     //                 {
//     //                     ApplicationArea = Basic, Suite;
//     //                     Caption = 'Selected Journal Lines';
//     //                     Enabled = CanCancelApprovalForJnlLine or CanCancelFlowApprovalForLine;
//     //                     Image = CancelApprovalRequest;
//     //                     ToolTip = 'Cancel sending selected journal lines for approval.';

//     //                     trigger OnAction()
//     //                     var
//     //                         [SecurityFiltering(SecurityFilter::Filtered)]
//     //                         GenJournalLine: Record "Gen. Journal Line";
//     //                         ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     //                     begin
//     //                         GetCurrentlySelectedLines(GenJournalLine);
//     //                         ApprovalsMgmt.TryCancelJournalLineApprovalRequests(GenJournalLine);
//     //                     end;
//     //                 }
//     //             }
//     //         }
//     //     }
//     // }
//     // procedure SetApprovalStateForBatch(GenJournalBatch: Record "Gen. Journal Batch"; GenJournalLine: Record "Gen. Journal Line"; var OpenApprovalEntriesExistForCurrentUser: Boolean; var OpenApprovalEntriesOnJournalBatchExist: Boolean; var OpenApprovalEntriesOnBatchOrAnyJournalLineExist: Boolean; var CanCancelApprovalForJournalBatch: Boolean; var LocalCanRequestFlowApprovalForBatch: Boolean; var LocalCanCancelFlowApprovalForBatch: Boolean; var LocalCanRequestFlowApprovalForBatchAndAllLines: Boolean; var LocalApprovalEntriesExistSentByCurrentUser: Boolean; var EnabledGeneralJournalBatchWorkflowsExist: Boolean; var EnabledGeneralJournalLineWorkflowsExist: Boolean)
//     // var
//     //     ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     //     WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
//     //     WorkflowEventHandling: Codeunit "Workflow Event Handling";
//     //     WorkflowManagement: Codeunit "Workflow Management";
//     //     CanRequestFlowApprovalForAllLines: Boolean;
//     // begin
//     //     OpenApprovalEntriesExistForCurrentUser := OpenApprovalEntriesExistForCurrentUser or ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(GenJournalBatch.RecordId);
//     //     OpenApprovalEntriesOnJournalBatchExist := ApprovalsMgmt.HasOpenApprovalEntries(GenJournalBatch.RecordId);
//     //     OpenApprovalEntriesOnBatchOrAnyJournalLineExist := OpenApprovalEntriesOnJournalBatchExist or ApprovalsMgmt.HasAnyOpenJournalLineApprovalEntries(GenJournalLine."Journal Template Name", GenJournalLine."Journal Batch Name");
//     //     CanCancelApprovalForJournalBatch := ApprovalsMgmt.CanCancelApprovalForRecord(GenJournalBatch.RecordId);
//     //     WorkflowWebhookManagement.GetCanRequestAndCanCancelJournalBatch(GenJournalBatch, LocalCanRequestFlowApprovalForBatch, LocalCanCancelFlowApprovalForBatch, CanRequestFlowApprovalForAllLines);
//     //     LocalCanRequestFlowApprovalForBatchAndAllLines := LocalCanRequestFlowApprovalForBatch and CanRequestFlowApprovalForAllLines;
//     //     LocalApprovalEntriesExistSentByCurrentUser := ApprovalsMgmt.HasApprovalEntriesSentByCurrentUser(GenJournalBatch.RecordId) or ApprovalsMgmt.HasApprovalEntriesSentByCurrentUser(GenJournalLine.RecordId);

//     //     EnabledGeneralJournalLineWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::"Gen. Journal Line", WorkflowEventHandling.RunWorkflowOnSendGeneralJournalLineForApprovalCode());
//     //     EnabledGeneralJournalBatchWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::"Gen. Journal Batch", WorkflowEventHandling.RunWorkflowOnSendGeneralJournalBatchForApprovalCode());
//     // end;

//     //  local procedure SetControlAppearance1()
//     // begin
//     //     SetApprovalState(Rec.RecordId, OpenApprovalEntriesOnJnlBatchExist, CanRequestFlowApprovalForBatch, CanCancelFlowApprovalForLine, OpenApprovalEntriesExistForCurrUser, OpenApprovalEntriesOnJnlLineExist, OpenApprovalEntriesOnBatchOrCurrJnlLineExist, CanCancelApprovalForJnlLine, CanRequestFlowApprovalForBatchAndCurrentLine);
//     //     ShowWorkflowStatusOnLine := CurrPage.WorkflowStatusLine.PAGE.SetFilterOnWorkflowRecord(Rec.RecordId);
//     //     SetPayrollAppearance();
//     // end;

//     // procedure SetApprovalState(RecordId: RecordId; OpenApprovalEntriesOnJournalBatchExist: Boolean; LocalCanRequestFlowApprovalForBatch: Boolean; var LocalCanCancelFlowApprovalForLine: Boolean; var OpenApprovalEntriesExistForCurrentUser: Boolean; var OpenApprovalEntriesOnJournalLineExist: Boolean; var OpenApprovalEntriesOnBatchOrCurrentJournalLineExist: Boolean; var CanCancelApprovalForJournalLine: Boolean; var LocalCanRequestFlowApprovalForBatchAndCurrentLine: Boolean)
//     // var
//     //     ApprovalsMgmt: Codeunit "Approvals Mgmt.";
//     //     WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
//     //     CanRequestFlowApprovalForLine: Boolean;
//     // begin
//     //     OpenApprovalEntriesExistForCurrentUser := OpenApprovalEntriesExistForCurrentUser or ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RecordId);
//     //     OpenApprovalEntriesOnJournalLineExist := ApprovalsMgmt.HasOpenApprovalEntries(RecordId);
//     //     OpenApprovalEntriesOnBatchOrCurrentJournalLineExist := OpenApprovalEntriesOnJournalBatchExist or OpenApprovalEntriesOnJournalLineExist;
//     //     CanCancelApprovalForJournalLine := ApprovalsMgmt.CanCancelApprovalForRecord(RecordId);
//     //     WorkflowWebhookManagement.GetCanRequestAndCanCancel(RecordId, CanRequestFlowApprovalForLine, LocalCanCancelFlowApprovalForLine);
//     //     LocalCanRequestFlowApprovalForBatchAndCurrentLine := LocalCanRequestFlowApprovalForBatch and CanRequestFlowApprovalForLine;
//     // end;

//     // var
//     // OpenApprovalEntriesOnBatchOrAnyJnlLineExist:Boolean;
//     // CanRequestFlowApprovalForBatchAndAllLines: Boolean;
//     // EnabledGenJnlBatchWorkflowsExist:Boolean;
//     // OpenApprovalEntriesOnBatchOrCurrJnlLineExist:Boolean;
//     // CanRequestFlowApprovalForBatchAndCurrentLine:Boolean;
//     // EnabledGenJnlLineWorkflowsExist:Boolean;



//     var
//         ApprovalsMgmtStd: Codeunit "Approvals Mgmt.";
//         EditabilityG: Boolean;
// }
