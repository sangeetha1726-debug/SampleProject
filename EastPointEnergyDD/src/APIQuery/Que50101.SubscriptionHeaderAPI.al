query 50101 "Subscription Header API"
{
    APIGroup = 'API';
    APIPublisher = 'DemandDynamics';
    APIVersion = 'v1.0';
    EntityName = 'SubscriptionHdr';
    EntitySetName = 'SubscriptionHdrs';
    QueryType = API;

    elements
    {
        dataitem(subscriptionHeader; "Subscription Header")
        {
            column(archivedSubLinesExist; "Archived Sub. Lines exist")
            {
            }
            column(billToAddress; "Bill-to Address")
            {
            }
            column(billToAddress2; "Bill-to Address 2")
            {
            }
            column(billToCity; "Bill-to City")
            {
            }
            column(billToContact; "Bill-to Contact")
            {
            }
            column(billToContactNo; "Bill-to Contact No.")
            {
            }
            column(billToCountryRegionCode; "Bill-to Country/Region Code")
            {
            }
            column(billToCounty; "Bill-to County")
            {
            }
            column(billToCustomerNo; "Bill-to Customer No.")
            {
            }
            column(billToName; "Bill-to Name")
            {
            }
            column(billToName2; "Bill-to Name 2")
            {
            }
            column(billToPostCode; "Bill-to Post Code")
            {
            }
            column(createdInContractLine; "Created in Contract line")
            {
            }
            column(customerPriceGroup; "Customer Price Group")
            {
            }
            column(customerReference; "Customer Reference")
            {
            }
            column(description; Description)
            {
            }
            column(endUserAddress; "End-User Address")
            {
            }
            column(endUserAddress2; "End-User Address 2")
            {
            }
            column(endUserCity; "End-User City")
            {
            }
            column(endUserContact; "End-User Contact")
            {
            }
            column(endUserContactNo; "End-User Contact No.")
            {
            }
            column(endUserCountryRegionCode; "End-User Country/Region Code")
            {
            }
            column(endUserCounty; "End-User County")
            {
            }
            column(endUserCustomerName; "End-User Customer Name")
            {
            }
            column(endUserCustomerName2; "End-User Customer Name 2")
            {
            }
            column(endUserCustomerNo; "End-User Customer No.")
            {
            }
            column(endUserEMail; "End-User E-Mail")
            {
            }
            column(endUserFaxNo; "End-User Fax No.")
            {
            }
            column(endUserPhoneNo; "End-User Phone No.")
            {
            }
            column(endUserPostCode; "End-User Post Code")
            {
            }
            column(itemNo; "Item No.")
            {
            }
            column("key"; "Key")
            {
            }
            column(no; "No.")
            {
            }
            column(noSeries; "No. Series")
            {
            }
            column(plannedSubLinesExist; "Planned Sub. Lines exist")
            {
            }
            column(provisionEndDate; "Provision End Date")
            {
            }
            column(provisionStartDate; "Provision Start Date")
            {
            }
            column(quantity; Quantity)
            {
            }
            column(serialNo; "Serial No.")
            {
            }
            column(shipToAddress; "Ship-to Address")
            {
            }
            column(shipToAddress2; "Ship-to Address 2")
            {
            }
            column(shipToCity; "Ship-to City")
            {
            }
            column(shipToCode; "Ship-to Code")
            {
            }
            column(shipToContact; "Ship-to Contact")
            {
            }
            column(shipToCountryRegionCode; "Ship-to Country/Region Code")
            {
            }
            column(shipToCounty; "Ship-to County")
            {
            }
            column(shipToName; "Ship-to Name")
            {
            }
            column(shipToName2; "Ship-to Name 2")
            {
            }
            column(shipToPostCode; "Ship-to Post Code")
            {
            }
            column(sourceNo; "Source No.")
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
            column("type"; "Type")
            {
            }
            column(unitOfMeasure; "Unit of Measure")
            {
            }
            column(variantCode; "Variant Code")
            {
            }
            column("version"; "Version")
            {
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
