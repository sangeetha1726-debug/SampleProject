query 50102 "SubscriptionLineAPI.al"
{
    APIGroup = 'API';
    APIPublisher = 'DemandDynamics';
    APIVersion = 'v1.0';
    EntityName = 'SubscriptionLine';
    EntitySetName = 'SubscriptionLines';
    QueryType = API;

    elements
    {
        dataitem(subscriptionLine; "Subscription Line")
        {
            column(amount; Amount)
            {
            }
            column(amountLCY; "Amount (LCY)")
            {
            }
            column(billingBasePeriod; "Billing Base Period")
            {
            }
            column(billingRhythm; "Billing Rhythm")
            {
            }
            column(calculationBase; "Calculation Base %")
            {
            }
            column(calculationBaseAmount; "Calculation Base Amount")
            {
            }
            column(calculationBaseAmountLCY; "Calculation Base Amount (LCY)")
            {
            }
            column(cancellationPossibleUntil; "Cancellation Possible Until")
            {
            }
            column(closed; Closed)
            {
            }
            column(createContractDeferrals; "Create Contract Deferrals")
            {
            }
            column(createdInContractLine; "Created in Contract line")
            {
            }
            column(currencyCode; "Currency Code")
            {
            }
            column(currencyFactor; "Currency Factor")
            {
            }
            column(currencyFactorDate; "Currency Factor Date")
            {
            }
            column(customerPriceGroup; "Customer Price Group")
            {
            }
            column(description; Description)
            {
            }
            column(dimensionSetID; "Dimension Set ID")
            {
            }
            column(discount; Discount)
            {
            }
            column(discountPercentage; "Discount %")
            {
            }
            column(discountAmount; "Discount Amount")
            {
            }
            column(discountAmountLCY; "Discount Amount (LCY)")
            {
            }
            column(entryNo; "Entry No.")
            {
            }
            column(excludeFromPriceUpdate; "Exclude from Price Update")
            {
            }
            column(extensionTerm; "Extension Term")
            {
            }
            column(indent; Indent)
            {
            }
            column(initialTerm; "Initial Term")
            {
            }
            column(invoicingItemNo; "Invoicing Item No.")
            {
            }
            column(invoicingVia; "Invoicing via")
            {
            }
            column(itemNo; "Item No.")
            {
            }
            column(nextBillingDate; "Next Billing Date")
            {
            }
            column(nextPriceUpdate; "Next Price Update")
            {
            }
            column(noticePeriod; "Notice Period")
            {
            }
            column(partner; Partner)
            {
            }
            column(periodCalculation; "Period Calculation")
            {
            }
            column(plannedSubLineExists; "Planned Sub. Line exists")
            {
            }
            column(price; Price)
            {
            }
            column(priceLCY; "Price (LCY)")
            {
            }
            column(priceBindingPeriod; "Price Binding Period")
            {
            }
            column(pricingUnitCostSurcharge; "Pricing Unit Cost Surcharge %")
            {
            }
            column(quantity; Quantity)
            {
            }
            column(renewalTerm; "Renewal Term")
            {
            }
            column(selected; Selected)
            {
            }
            column(shortcutDimension1Code; "Shortcut Dimension 1 Code")
            {
            }
            column(shortcutDimension2Code; "Shortcut Dimension 2 Code")
            {
            }
            column(sourceNo; "Source No.")
            {
            }
            column(sourceType; "Source Type")
            {
            }
            column(subHeaderCustomerNo; "Sub. Header Customer No.")
            {
            }
            column(subscriptionContractLineNo; "Subscription Contract Line No.")
            {
            }
            column(subscriptionContractNo; "Subscription Contract No.")
            {
            }
            column(subscriptionDescription; "Subscription Description")
            {
            }
            column(subscriptionHeaderNo; "Subscription Header No.")
            {
            }
            column(subscriptionLineEndDate; "Subscription Line End Date")
            {
            }
            column(subscriptionLineStartDate; "Subscription Line Start Date")
            {
            }
            column(subscriptionPackageCode; "Subscription Package Code")
            {
            }
            column(supplierReferenceEntryNo; "Supplier Reference Entry No.")
            {
            }
            column(systemCreatedAt; SystemCreatedAt)
            {
            }
            column(systemCreatedBy; SystemCreatedBy)
            {
            }
            column(systemId; SystemId)
            {
            }
            column(systemModifiedAt; SystemModifiedAt)
            {
            }
            column(systemModifiedBy; SystemModifiedBy)
            {
            }
            column(template; Template)
            {
            }
            column(termUntil; "Term Until")
            {
            }
            column(unitCost; "Unit Cost")
            {
            }
            column(unitCostLCY; "Unit Cost (LCY)")
            {
            }
            column(usageBasedBilling; "Usage Based Billing")
            {
            }
            column(usageBasedPricing; "Usage Based Pricing")
            {
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
