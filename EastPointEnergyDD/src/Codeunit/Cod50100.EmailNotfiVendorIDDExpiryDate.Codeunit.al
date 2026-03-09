codeunit 50100 EmailNotfiVendorIDDExpiryDate
{
    trigger OnRun()
    begin
        SendEmailWithAttachment();
    end;

    procedure SendEmailWithAttachment()
    var
        ReportExample: Report "Vendor IDD Expiry Date";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        TempBlob: Codeunit "Temp Blob";
        InStr: Instream;
        OutStr: OutStream;
        ReportParameters: Text;
        usersetup: Record "User Setup";
        ToReciepent: Text;
        LSubject: Text; //Label 'IDD Expiration Report - Date';
        LBody: Text; //Label 'Attached is the IDD Expiration Report for (date). Please ensure IDD has been renewed for each vendor. Thanks!';
    begin
        // // ReportParameters := ReportExample.RunRequestPage();
        ToReciepent := '';
        Clear(InStr);
        Clear(OutStr);
        TempBlob.CreateInStream(InStr);
        TempBlob.CreateOutStream(OutStr);
        Report.SaveAs(Report::"Vendor IDD Expiry Date", ReportParameters, ReportFormat::Excel, OutStr);//DD4640 ++ 2Mar2026 changed to excel from PDF
        usersetup.SetRange("IDD Expire notification", true);
        if usersetup.FindFirst() then
            repeat
                if ToReciepent = '' then
                    ToReciepent := usersetup."E-Mail"
                else
                    ToReciepent := ToReciepent + ';' + usersetup."E-Mail";
            until usersetup.Next() = 0;
        LSubject := 'IDD Expiration Report - ' + Format(WorkDate());
        LBody := '<p>Hi,<br><br> Attached is the IDD Expiration Report for' + Format(WorkDate()) + '. Please ensure IDD has been renewed for each vendor. <br><br> Thanks,<br> East Point Energy';
        EmailMessage.Create(ToReciepent, LSubject, LBody, true);
        //EmailMessage.Create(ToReciepent, LSubject, LBody);
        // EmailMessage.Create('skannusamy@demanddynamics.com', 'Vendor IDD Expiry Details', 'PleaseFindattachments');
        // TempBlob.CreateOutStream(OutStr);
        // Report.SaveAs(Report::"Vendor IDD Expiry Date", '', ReportFormat::Pdf, OutStr);tbikshmareddy@demanddynamics.com
        // TempBlob.CreateInStream(InStr);
        EmailMessage.AddAttachment('IDD Expiration Report - ' + Format(WorkDate()) + '.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', InStr);
        Email.Send(EmailMessage);
        // Message('Mail Sent Successfully');
    end;
    //Send an email with attachment of the report "Vendor IDD Expiry Date"}```
    var
    // Email: Codeunit Email;
    // EmailMessage: Codeunit "Email Message";
    // TempBlob: Codeunit "Temp Blob";
    // InStr: Instream;
    // OutStr: OutStream;
    // ReportParameters: Text;
}
