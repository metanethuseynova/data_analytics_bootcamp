create  TABLE Campaigns(
CampaignID INT not null,
CampaignName NVARCHAR(100) not null,
DiscountPercent DECIMAL(5,2) not null,
StartDate DATE not null,
EndDate DATE not null,
CampaignStatus NVARCHAR(20)not null,
CONSTRAINT pk_campaigns primary key(CampaignID),
CONSTRAINT ck_discount_percent
CHECK (DiscountPercent between 0 and 100)
 )
