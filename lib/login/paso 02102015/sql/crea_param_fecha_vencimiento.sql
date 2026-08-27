declare @parametro int

set @parametro=(select max(id_parametro) from parametro)
set @parametro=@parametro+1
insert into parametro(id_parametro,nombre,valor,id_empresa) values (@parametro,'fecha_vencimiento','20151210',1)