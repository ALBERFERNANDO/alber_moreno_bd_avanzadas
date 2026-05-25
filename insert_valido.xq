(: Inserción válida de un nuevo empleado :)

update insert
<employee employee_id="743">
  <first_name>Alber</first_name>
  <last_name>Moreno</last_name>
</employee>
into doc("/db/hr_xml/data/alber_moreno.xml")//employees

(: ========================= :)

doc("/db/hr_xml/data/alber_moreno.xml")//employee[@employee_id="743"]