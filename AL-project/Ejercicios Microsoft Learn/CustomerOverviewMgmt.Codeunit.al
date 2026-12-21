codeunit 50332 "Customer Overview Mgmt"
{
    trigger OnRun()
    var
        CustomerOverview: Record "Customer Overview";
        Customer: Record Customer;
        SourceCode: Record "Source Code";
        GLEntry: Record "G/L Entry";
        NextEntryNo: Integer;
    begin
        // Continue the entry numbering after the last stored summary row.
        if CustomerOverview.FindLast() then
            NextEntryNo := CustomerOverview."Entry No." + 1
        else
            NextEntryNo := 1;

        // Build one summary row for each customer and source-code combination.
        if SourceCode.FindSet() then
            repeat
                if Customer.FindSet() then
                    repeat
                        GLEntry.SetRange("Source Type", GLEntry."Source Type"::Customer);
                        GLEntry.SetRange("Source Code", SourceCode.Code);
                        GLEntry.SetRange("Source No.", Customer."No.");

                        // Sum only matching ledger entries before inserting the summary.
                        if GLEntry.FindSet() then begin
                            GLEntry.CalcSums(Amount);
                            CustomerOverview.Init();
                            CustomerOverview."Entry No." := NextEntryNo;
                            CustomerOverview."Customer No." := Customer."No.";
                            CustomerOverview."Customer Name" := Customer.Name;
                            CustomerOverview."Source Code" := SourceCode.Code;
                            CustomerOverview.Amount := GLEntry.Amount;
                            CustomerOverview."Last Run Date" := CurrentDateTime();
                            CustomerOverview.Insert(true);
                            NextEntryNo += 1;
                        end;
                    until Customer.Next() = 0;
            until SourceCode.Next() = 0;
    end;
}
