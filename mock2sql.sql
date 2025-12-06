drop table if exists RawProductionOrder;
Create Table RawProductionOrder (
OrderID	varchar(200),
OrderDate date,
OrderTime time,
Year int,
Month int,
MonthName varchar(200),
Quarter varchar(200),
DayOfWeek varchar(200),
CustomerID varchar(200),
CustomerName varchar(200),
CustomerType	varchar(200),
CustomerCity	varchar(200),
CustomerCountry	varchar(200),
ContactEmail	varchar(200),
ContactPhone	bigint,
ProductID	varchar(200),
ProductName	varchar(200),
ProductCode	varchar(200),
ProductCategory	varchar(200),
ProductSubCategory	varchar(200),
ProductDescription	varchar(200),
OrderQuantity	int,
UnitPrice	numeric(10,2),
TotalPrice	numeric(10,2),
DeliveryDate	date,
DeliveryLocation	varchar(200),
FactoryID	varchar(200),
FactoryName	varchar(200),
FactoryLocation	varchar(200),
FactoryCity	varchar(200),
FactoryCountry	varchar(200),
FactoryCapacity	int,
AssemblyLineID	varchar(200),
AssemblyLineName	varchar(200),
LineType	varchar(200),
LineCapacity	int,
CurrentLoad	int,
ScheduledStartDate	date,
ActualStartDate	date,
ScheduledEndDate	date,
ActualEndDate	date,
ProductionStatus	varchar(200),
CompletionPercent	int,
QualityScore	numeric(10,2),
Defects	int,
ReworkRequired	varchar(200),
ScheduledDelivery	date,
ActualDelivery	date,
DeliveryStatus	varchar(200),
DelayDays	int,
Notes	varchar(200)
);

Select * from RawProductionOrder;

copy RawProductionOrder
from 'D:\DA BA class\Mock\Mock_N\orders.csv'
delimiter ','
csv header;


drop table rawmachinedate;
Create table rawmachinedate(
LogID	Varchar(200),
LogDate	Date,
LogTime	time,
Year	int,
Month	int,
MachineID	Varchar(200),
MachineName	Varchar(200),
MachineModel	Varchar(200),
MachineType	Varchar(200),
Manufacturer	Varchar(200),
FactoryID	Varchar(200),
FactoryName	Varchar(200),
AssemblyLineID	Varchar(200),
AssemblyLineName	Varchar(200),
Temperature	numeric(10,2),
Humidity	numeric(10,2),
Pressure	numeric(10,2),
Vibration	numeric(10,2),
RPM	int,
Power	numeric(10,2),
Status	varchar(200),
HealthScore	numeric(10,2),
MaintenanceAlert varchar(200),
Efficiency	numeric(10,2),
Uptime	int,
Downtime	int,
IdleTime	int,
ProductionCount	int,
ErrorCode	Varchar(200),
ErrorDescription	Varchar(200),
LastMaintenanceDate	Date,
NextMaintenanceDate	Date
);

select * from rawmachinedate;

copy rawmachinedate
from 'D:\DA BA class\Mock\Mock_N\machine.csv'
delimiter ','
csv header;

create table raw_quality_inspection(
InspectionID	Varchar(100),
InspectionDate	date,
InspectionTime	time,
Year	int,
Month	int,
OrderID	Varchar(100),
ProductID	Varchar(100),
ProductName	Varchar(100),
BatchNumber	Varchar(100),
InspectorID	Varchar(100),
InspectorName	Varchar(100),
InspectorDepartment	Varchar(100),
Department	Varchar(100),
FactoryID	Varchar(100),
FactoryName	Varchar(100),
AssemblyLineID	Varchar(100),
AssemblyLineName	Varchar(100),
QuantityInspected	int,
QuantityDefective	int,
DefectRate	numeric(10,2),
SampleSize	int,
DefectType	Varchar(100),
DefectCode	Varchar(100),
DefectSeverity	Varchar(100),
DefectDescription	Varchar(100),
Dimension1	numeric(10,2),
Dimension2	numeric(10,2),
Weight	numeric(10,2),
VisualQuality	Varchar(100),
FunctionalTest	Varchar(100),
InspectionStatus	Varchar(100),
InspectionResult	Varchar(100),
ReworkRequired	Varchar(100),
Approved	Varchar(100),
ApprovedBy	Varchar(100),
Notes	Varchar(100),
PhotoPath	Varchar(100)
);

copy raw_quality_inspection
from 'D:\DA BA class\Mock\Mock_N\Quality.csv'
delimiter ','
csv header

select * from Raw_quality_inspection;

create table Raw_supply_Chain(
InventoryID	varchar(100),
InventoryDate	date,
Year	int,
Month	int,
PartID	varchar(100),
PartName	varchar(100),
PartCode	varchar(100),
PartCategory	varchar(100),
PartDescription	varchar(100),
SupplierID	varchar(100),
SupplierName	varchar(100),
SupplierCity	varchar(100),
SupplierCountry	varchar(100),
SupplierRating	numeric(10,2),
WarehouseID	varchar(100),
WarehouseName	varchar(100),
WarehouseLocation	varchar(100),
WarehouseCity	varchar(100),
QuantityOnHand	int,
QuantityReserved	int,
QuantityDamaged	int,
AvailableQuantity	int,
ReorderLevel	int,
ReorderQuantity	int,
LeadTimeDays	int,
UnitCost	numeric(10,2),
TotalCost	numeric(10,2),
SupplierLeadTime	int,
ReceiveDate	date,
InvoiceNumber	varchar(100),
InvoiceAmount	numeric(10,2),
Status	varchar(100),
ExpiryDate	date,
StorageLocation	varchar(100),
LastStockUpdate	date,
Notes	varchar(100)
);

Select * from Raw_supply_chain;

copy Raw_supply_chain
from 'D:\DA BA class\Mock\Mock_N\Supply.csv'
delimiter ','
csv header;