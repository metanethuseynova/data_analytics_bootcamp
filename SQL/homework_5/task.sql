
Tələb olunur:
Ad və soyadı təmizləyin (sağ-sol boşluqları silin).

select * from master.dbo.Customers  

select trim(FullName)  from  master.dbo.Customers  

Ad və soyadın ilk hərfini böyük edin, qalanlarını kiçik edin. 

SELECT    UPPER(LEFT(TRIM(FullName), 1)) +
    LOWER(SUBSTRING(TRIM(FullName), 2, CHARINDEX(' ', TRIM(FullName) + ' ') - 2)) + ' ' +
    UPPER(LEFT(LTRIM(SUBSTRING(TRIM(FullName), CHARINDEX(' ', TRIM(FullName) + ' ') + 1, LEN(TRIM(FullName))), 1)) +
    LOWER(SUBSTRING(LTRIM(SUBSTRING(TRIM(FullName), CHARINDEX(' ', TRIM(FullName) + ' ') + 1, LEN(TRIM(FullName))), 2, LEN(FullName))) AS FormattedName
FROM master.dbo.Customers  
 

Bütün telefon nömrələrini vahid formata salın: +994XXXXXXXXX

SELECT '+994' + RIGHT( REPLACE (phone,'994', ''), 9 ) AS StandardPhone FROM master.dbo.Customers

Email domain hissəsini ayrıca sütun kimi çıxarın

select  substring(email,charindex('@',email)+1,len(email)) from  master.dbo.Customers  

Email-də "@" olmayan səhv dataları tapın.
Sadəcə Select işlədin.

select * from master.dbo.Customers  
where email not like '%@%' or email is null




CASE 2 – Maskalanmış Kart Nömrəsi
Bank sistemində kart nömrələri təhlükəsizlik səbəbi ilə maskalanmalıdır.
Tələb olunur:
Kart nömrəsinin yalnız son 4 rəqəmi görünsün:

select * from master.dbo.Cards 

select replicate('*',12)+ right(CardNumber,4) from master.dbo.Cards 

Kart nömrəsinin uzunluğu 16 deyilsə, səhv kimi işarələyin.

select CardNumber as incorrect from master.dbo.Cards 
where len(CardNumber)<> 16
or CardNumber is null

Kart nömrəsində yalnız rəqəm olub-olmadığını yoxlayın (PATINDEX istifadə edin).  

select * from master.dbo.Cards   
where  patindex('%[^0-9]%',CardNumber)>0
